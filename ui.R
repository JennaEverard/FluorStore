
# ===================================================
# FluorStore Shiny Webapp UI
# Author: Jenna Everard (jenna.everard@columbia.edu)
# Last Updated: January 2027
# ===================================================

library(shiny)
library(bslib)

library(countrycode)
countries <- sort(unique(na.omit(codelist$country.name.en)))

library(leaflet)

fluidPage(
  
  theme = bs_theme(
    version = 5, 
    bootswatch = "brite",
    primary = "#E1BBE7"),
  
  # ===================================================
  # Custom HTML Styling
  # ===================================================
  
  tags$head(
    tags$style(HTML("
    
      .login {
        padding: 25px 20px;
        background-color: rgba(0,0,0,0.12);
        border-radius: 12px;
        margin-top: 20px;
      }
      
      .title {
        font-size: 23px;
        font-weight: bold;
        text-align: center;
        margin-bottom: 30px;
      }
      
      .logo {
        font-size: 40px;
        text-align: center;
        margin-bottom: 10px;
      }
      
      .login_button {
        width: 100%;
        margin-top: 10px;
      }
      
      .login_status {
        padding: 15px;
        border-radius: 8px;
        margin-top: 20px;
        text-align: center;
        font-weight: bold;
      }
      
      .access_granted {
        background-color: #204d38;
        color: #b8f5ce;
        border: 1px solid #4caf7d;
      }
      
      .access_denied {
        background-color: #592e35;
        color: #ffd0d0;
        border: 1px solid #d96a73;
      }
      
      .main {
        padding: 25px;
      }
      
      .content_tab {
        padding-top: 25px;
      }
    "))
  ),
  
  fluidRow(
    column(
      width = 3,
      div(
        class = 'login',
        div(
          class = 'logo',
          "⛰︎"
        ),
        div(
          class = 'title',
          "FluorStore:", br(), "Fluorite Database"
        ),
        hr(),
        
        textInput(
          inputId = "username",
          label = "Username"
        ),
        
        passwordInput(
          inputId = "password",
          label = "Password"
        ),
        
        actionButton(
          inputId = "login",
          label = "Login",
          class = "btn-primary login_button"
        ),
        
        uiOutput("login_status")
        
      )
    ),
    
    column(
      width = 9,
      
      div(
        class = "main",
        tabsetPanel(
          id = "content_tab",
          
          tabPanel(
            title = "Sample Site",
            value = "sample_site",
            
            layout_columns(
              col_widths = 6,
              card(
                card_header("Identification"),
                textInput("site_name", 
                          label = "Name: ", 
                          value = "i.e. Gonzales Project"),
                textInput("site_id", 
                          label = "ID: ",
                          value = "i.e. GP"),
                textInput("mining_district",
                          label = "Mining District Name: ",
                          value = "i.e. Joyita Hills")
              ),
              card(
                card_header("Admninistrative Location"),
                textInput("city",
                          label = "City: ",
                          value = ""),
                textInput("county",
                          label = "County: ",
                          value = ""),
                selectizeInput("state",
                               label = "State",
                               choices = c("Select a state..." = "", state.name),
                               selected = "",
                               options = list(placeholder = "Type to search states...")),
                selectizeInput("country",
                               label = "Country",
                               choices = c("Select a country..." = "", countries),
                               selected = "",
                               options = list(placeholder = "Type to search countries..."))
              ),
              card(
                card_header('Precise Location'),
                p("Enter coordinates manually or click a location on the map"),
                layout_columns(
                  col_widths = c(6,6),
                  numericInput("latitude",
                               label = "Latitude",
                               value = NA,
                               min = -90,
                               max = 90,
                               step = 0.000001),
                  numericInput("longitude",
                               label = "Longitude",
                               value = NA,
                               min = -180,
                               max = 180,
                               step = 0.000001)
                ),
                leafletOutput("map", height = "350px")
              ),
              card(
                card_header("Geology"),
                textAreaInput("geology",
                          label = "Geologic Setting: ",
                          value = "",
                          rows = 5,
                          resize = "vertical"),
                textAreaInput("tectonic",
                          label = "Tectonic Setting: ",
                          value = "",
                          rows = 5,
                          resize = "vertical")
              ),
              card(
                card_header("Mining History")
              )
            )
          ),
          
          tabPanel(
            title = "Sample",
            value = "sample",
            h3("Sample")
          )
        )
      )
    )
    
  )
)
