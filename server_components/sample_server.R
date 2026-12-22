sample_server <- function(input, output, session, db_connection, authenticated, samplesites_updated) {
  
  # ===================================================
  # Update options for sample site ID input
  # ===================================================
  observeEvent(list(db_connection(), samplesites_updated()), {
    
    con <- db_connection()
    
    # if DB connection fails, keep the selections blank
    if(is.null(con) || !DBI::dbIsValid(con)) {
      updateSelectizeInput(
        session,
        "sample_site_id",
        choices = character(0),
        selected = character(0)
      )
      return()
    }
    
    tryCatch ({
      
      # Get site ID options from the database
      sites <- DBI::dbGetQuery(con, "SELECT id FROM sample_site ORDER BY id")
      
      # when DB connection succeeds, update options for sample site ID
      updateSelectizeInput(
        session,
        "sample_site_id",
        choices = sites$id,
        selected = character(0),
        options = list(placeholder = "Select a sample site...")
      )
    }, error = function(e) {
      showNotification(
        paste("Error Loading Sample Sites:", e$message), type="error"
      )
    })
  }, ignoreNULL = FALSE)
  
  # ===================================================
  # Push a sample to the database
  # ===================================================
  observeEvent(input$save_sample, {
    
    # Check whether every input and input type is valid
    invalid_text_input <- vapply(c("descriptive_name", "description"),
                                 function(id) {
                                   value <- input[[id]]
                                   is.null(value) || length(value) != 1 || is.na(value) || 
                                     !nzchar(trimws(as.character(value)))
                                 }, logical(1))
    
    invalid_sample_site_id <- (is.null(input$sample_site_id) || length(input$sample_site_id) == 0)
    invalid_material <- (is.null(input$material) || length(input$material) == 0)
    invalid_color <- (is.null(input$color) || length(input$color) == 0)
    invalid_sample_id <- (is.null(input$sample_id) || length(input$sample_id) != 1 ||
                          !is.numeric(input$sample_id) || !is.finite(input$sample_id))
    
    # If any are not valid, display an error message and don't continue
    if( any(invalid_text_input) || invalid_sample_site_id || invalid_material || 
        invalid_color || invalid_sample_id ) {
      showNotification("Please complete all required fields before submitting",
                       type = "error", duration = 5)
      return(NULL)
    }
    
    color_string <- paste(input$color, collapse = ", ")
    
    # set up INSERT SQL query
    query <- "
      INSERT INTO sample(site_id, sample_id, full_name, material, color, description)
      VALUES (?, ?, ?, ?, ?, ?)
    "
    
    values <- list(
      input$sample_site_id, input$sample_id, input$descriptive_name, input$material, 
      input$color_string, input$description
    )
    
    # check that user is logged in
    if (!isTRUE(authenticated())) {
      showNotification("You must log in before submitting data", type = "error")
      return(NULL)
    }
    
    # check database connection
    con <- db_connection()
    if (is.null(con) || !DBI::dbIsValid(con)) {
      showNotification("Database connection lost. Please log in again", type = "error")
      return(NULL)
    }
    
    # try-catch loop to insert data
    tryCatch({
      DBI::dbExecute(con, query, params = values)
      
      # clear all input fields after a successful push to the DB
      updateSelectizeInput(session, "sample_site_id", selected = character(0))
      updateNumericInput(session, "sample_id", value = NA_real_)
      updateTextInput(session, "descriptive_name", value = "")
      updateSelectInput(session, "material", selected = character(0))
      updateSelectInput(session, "color", selected = character(0))
      updateTextInput(session, "description", value = "")
      
      # show sucess message
      showNotification("Sample Successfully Added!",
                       type = "message")
    }, error = function(e) {
      showNotification(paste("Error: ", e$message),
                       type = "error",
                       duration = NULL)
    })
  })
  
}
