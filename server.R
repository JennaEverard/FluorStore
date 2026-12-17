
# ===================================================
# FluorStore Shiny Webapp Server Side
# Author: Jenna Everard (jenna.everard@columbia.edu)
# Last Updated: January 2027
# ===================================================

library(shiny)
library(DBI)
library(RMariaDB)

db_host <- Sys.getenv("MYSQL_HOST", "localhost")
db_name <- Sys.getenv("MYSQL_DATABASE", "fluorstore")
db_port <- as.integer(Sys.getenv("MYSQL_PORT", "3306"))

db_ssl_mode <- Sys.getenv(
  "MYSQL_SSL_MODE",
  "required"
)

server <- function(input, output, session) {
  
  authenticated <- reactiveVal(FALSE)
  login_result <- reactiveVal(NULL)
  
  observeEvent(input$login, {
    username <- input$username
    password <- input$password
    
    authenticated(FALSE)
    login_result(NULL)
    
    if (is.null(username) || is.null(password) || !nzchar(username) || !nzchar(password)) {
      login_result("denied")
      return()
    }
    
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
      
      on.exit(
        DBI::dbDisconnect(con),
        add=TRUE
      )
      
      DBI::dbGetQuery(
        con,
        "SELECT * FROM sample_site LIMIT 0"
      )
      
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
  
  output$login_status <- renderUI({
    status <- login_result()
    
    if(is.null(status)) {
      return(NULL)
    }
    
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
}
