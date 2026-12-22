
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

# Categories for selection inputs:
minerals_and_metals <- sort(c(
  "Fluorspar", "Gold", "Silver", "Copper", "Lead", "Zinc", "Uranium", "Barite",
  "Iron", "Manganese", "Mica", "REE", "Tantalum", "Thorium", "Niobium"
))
sample_materials <- sort(c(
  "Fluorite", "Calcite", "Barite", "Quartz", "Linarite", "Galena", "Illite",
  "Jarosite", "Celadonite", "Malachite", "Opal", "Granite", "Gneiss", "Limestone",
  "Basalt", "Rhyolite", "Quartzite", "Other - Host Rock", "Other - DATEABLE mineralization",
  "Other - mineralization"
))
colors <- sort(c(
  "red", "orange", "yellow", "green", "blue", "purple", "colorless", "light blue",
  "dark blue", "light purple", "dark purple", "light green", "dark green", "black",
  "white", "brown", "light brown", "dark brown", "tan", "pink"
))
host_rocks <- sort(c(
  "limestone", "sandstone", "basalt", "granite", "gabbro", "quartzite", "diabase"
))

# UI defined in other files
source("ui_components/samplesite_ui.R", local = TRUE)
source("ui_components/sample_ui.R", local = TRUE)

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
    
    # ===================================================
    # Login Side Bar
    # ===================================================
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
    
    # ===================================================
    # Data Entry Tabs
    # ===================================================
    column(
      width = 9,
      
      div(
        class = "main",
        tabsetPanel(
          id = "content_tab",
          
          # Externally defined UI
          samplesite_ui(),
          sample_ui()
          
        )
      )
    )
    
  )
)
