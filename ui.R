
# ===================================================
# FluorStore Shiny Webapp UI
# Author: Jenna Everard (jenna.everard@columbia.edu)
# Last Updated: January 2027
# ===================================================

library(shiny)
library(bslib)

fluidPage(
  
  theme = bs_theme(
    version = 5, 
    bootswatch = "solar"),
  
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
        bakground-color: #592e35;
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
          "FluorStore: Fluorite Database"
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
            h3("Sample Site"),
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
