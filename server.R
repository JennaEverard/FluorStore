
# ===================================================
# FluorStore Shiny Webapp Server Side
# Author: Jenna Everard (jenna.everard@columbia.edu)
# Last Updated: January 2027
# ===================================================

library(shiny)
library(DBI)
library(RMariaDB)

# Set up database fields:
db_host <- Sys.getenv("MYSQL_HOST", "localhost")
db_name <- Sys.getenv("MYSQL_DATABASE", "fluorstore")
db_port <- as.integer(Sys.getenv("MYSQL_PORT", "3306"))
db_ssl_mode <- Sys.getenv(
  "MYSQL_SSL_MODE",
  "required"
)

# Externally defined server code
source("server_components/samplesite_server.R", local = TRUE)
source("server_components/sample_server.R", local = TRUE)

server <- function(input, output, session) {
  
  authenticated <- reactiveVal(FALSE)
  login_result <- reactiveVal(NULL)
  db_connection <- reactiveVal(NULL)
  samplesites_updated <- reactiveVal(0)
  
  # Import external server code
  samplesite_server(input, output, session, db_connection, authenticated, samplesites_updated)
  sample_server(input, output, session, db_connection, authenticated, samplesites_updated)
  
  # ===================================================
  # User authentication
  # ===================================================
  observeEvent(input$login, {
    username <- input$username
    password <- input$password
    
    authenticated(FALSE)
    login_result(NULL)
    
    # Close out old database connection
    old_con <- db_connection()
    if (!is.null(old_con) && DBI::dbIsValid(old_con)) {
      DBI::dbDisconnect(old_con)
    }
    db_connection(NULL)
    
    if (is.null(username) || is.null(password) || !nzchar(username) || !nzchar(password)) {
      login_result("denied")
      return()
    }
    
    # Try-catch loop for establishing a DB connection
    access <- tryCatch({
      con <- DBI::dbConnect(
        RMariaDB::MariaDB(),
        dbname = db_name,
        host = db_host,
        port = db_port,
        
        username = username,
        password = password,
        
        ssl.mode = db_ssl_mode
      )
      
      # Try-catch loop with an empty SELECT call to test username and password
      tryCatch({
        DBI::dbGetQuery(
          con,
          "SELECT * FROM sample_site LIMIT 0"
        )
      }, error = function(e) {
        DBI::dbDisconnect(con)
        stop(e)
      })
      
      db_connection(con)
      TRUE
      
    }, error = function(e) {
      message("MYSQL connection error: ", conditionMessage(e))
      FALSE
    })
    
    if (isTRUE(access)) {
      authenticated(TRUE)
      login_result("granted")
    } else {
      authenticated(FALSE)
      login_result("denied")
    }
    
  })
  
  # ===================================================
  # Update user authentication status
  # ===================================================
  output$login_status <- renderUI({
    status <- login_result()
    
    if(is.null(status)) {
      return(NULL)
    }
    
    # Green message box displayed if user info is correct
    if(status == "granted") {
      div(
        class = "login_status access_granted",
        div(
          style = "font-size: 22px",
          "\u2713"
        ),
        div("Access Granted")
      )
    }
    
    # Red message box displayed if user info is incorrect
    else {
      div(
        class = "login_status access_denied",
        div(
          style = "font-size: 22px",
          "\u2717"
        ),
        div("Access Denied")
      )
    }
  })
  
  # ===================================================
  # Close database connection when app is closed
  # ===================================================
  session$onSessionEnded(function() {
    con <- isolate(db_connection())
    if(!is.null(con) && DBI::dbIsValid(con)) {
      DBI::dbDisconnect(con)
    }
  })
  
  
}
