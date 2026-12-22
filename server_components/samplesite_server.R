samplesite_server <- function(input, output, session, db_connection, authenticated, samplesites_updated) {
  
  # ===================================================
  # Initialize map
  # ===================================================
  output$map <- renderLeaflet({
    
    # initial map is centered on the US
    map <- leaflet()
    map <- addProviderTiles(map, providers$Esri.WorldTopoMap)
    map <- setView(map, lng = -98, lat = 39, zoom = 3)
    return(map)
  })
  
  # ===================================================
  # Register location when map is clicked
  # ===================================================
  observeEvent(input$map_click, {
    
    click <- input$map_click
    
    # record lat and lon in respective input fields
    updateNumericInput(
      session,
      inputId = "latitude",
      value = round(click$lat, 6)
    )
    updateNumericInput(
      session,
      inputId = "longitude",
      value = round(click$lng, 6)
    )
  })
  
  # ===================================================
  # Update map when location entered manually
  # ===================================================
  observeEvent(list(input$latitude, input$longitude), {
    
    lat <- input$latitude
    lon <- input$longitude
    
    map <- leafletProxy("map")
    map <- clearGroup(map, "coordinate_marker")
    
    # if a lat/lon manual input is valid, add marker to map
    if(!is.null(lat) && !is.null(lon) &&
       length(lat) == 1 && length(lon) == 1 &&
       is.numeric(lat) && is.numeric(lon) &&
       is.finite(lat) && is.finite(lon) &&
       lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180) {
      map <- addMarkers(map, lng = lon, lat = lat, group = "coordinate_marker")
      map <- setView(map, lng = lon, lat = lat, zoom = 6)
    }
  })
  
  # ===================================================
  # Push a sample site to the database
  # ===================================================
  observeEvent(input$save_sample_site, {
    
    # Check whether every input and input type is valid
    invalid_text_input <- vapply(c("site_id", "site_name", "mining_district", "state",
                                   "country", "geology", "tectonic", "operator", "owner"),
                                 function(id) {
                                   value <- input[[id]]
                                   is.null(value) || length(value) != 1 || is.na(value) || 
                                     !nzchar(trimws(as.character(value)))
                                 }, logical(1))
    invalid_coordinates <- (is.null(input$latitude) || length(input$latitude) != 1 ||
                              !is.numeric(input$latitude) || !is.finite(input$latitude) ||
                              input$latitude < -90 || input$latitude > 90 ||
                              is.null(input$longitude) || length(input$longitude) != 1 ||
                              !is.numeric(input$longitude) || !is.finite(input$longitude) ||
                              input$longitude < -180 || input$longitude > 180)
    invalid_commodities <- (is.null(input$commodities) || length(input$commodities) == 0)
    invalid_year <- (is.null(input$operational) || length(input$operational) != 1 ||
                       !is.numeric(input$operational) || !is.finite(input$operational) ||
                       input$operational < 1500 || input$operational > 2050)
    invalid_checkbox <- (is.null(input$public) || length(input$public) != 1 || is.na(input$public))
    
    invalid_hostcheckbox <- (is.null(input$hosttype) || length(input$hosttype) != 1 || is.na(input$hosttype))
    invalid_host <- (is.null(input$host) || length(input$host) == 0)
    
    # If any are not valid, display an error message and don't continue
    if( any(invalid_text_input) || invalid_coordinates || invalid_commodities || 
        invalid_year || invalid_checkbox || invalid_hostcheckbox || invalid_host) {
      showNotification("Please complete all required fields before submitting",
                       type = "error", duration = 5)
      return(NULL)
    }
    
    # convert the commodities selections to a comma separated string
    commodities_string <- paste(input$commodities, collapse = ", ")
    host_string <- paste(input$host, collapse = ", ")
    
    # convert checkbox selection to a boolean value
    if (input$public == "1") {
      public_value = TRUE
    } else {
      public_value = FALSE
    }
    
    # set up INSERT SQL query
    query <- "
      INSERT INTO sample_site(id, name, mining_district, city, county,
        state, country, latitude, longitude, host_type, host, geologic_setting, tectonic_setting,
        commodities, operated_by, last_operational, public, owner)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    "
    
    values <- list(
      input$site_id, input$site_name, input$mining_district, input$city, input$county,
      input$state, input$country, input$latitude, input$longitude, input$host_type,
      input$host_string, input$geology, input$tectonic, commodities_string, input$operator, 
      input$operational, public_value, input$owner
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
      updateTextInput(session, "site_id", value = "")
      updateTextInput(session, "site_name", value = "")
      updateTextInput(session, "mining_district", value = "")
      updateTextInput(session, "city", value = "")
      updateTextInput(session, "county", value = "")
      updateTextInput(session, "geology", value = "")
      updateTextInput(session, "tectonic", value = "")
      updateTextInput(session, "operator", value = "")
      updateTextInput(session, "owner", value = "")
      
      updateNumericInput(session, "latitude", value = NA_real_)
      updateNumericInput(session, "longitude", value = NA_real_)
      updateNumericInput(session, "operational", value = NA_real_)
      
      updateSelectInput(session, "commodities", selected = character(0))
      updateSelectInput(session, "host", selected = character(0))
      
      updateCheckboxInput(session, "public", value = FALSE)
      updateCheckboxInput(session, "hosttype", value = FALSE)
      
      # update the sample site options in the sample UI
      samplesites_updated(samplesites_updated() + 1)
      
      # show sucess message
      showNotification("Sample Site Successfully Added!",
                       type = "message")
    }, error = function(e) {
      showNotification(paste("Error: ", e$message),
                       type = "error",
                       duration = NULL)
    })
  })
}
