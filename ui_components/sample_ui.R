sample_ui <- function() {
  tabPanel(
    title = "Sample",
    value = "sample",
    
    layout_columns(
      col_widths = 6,
      # ===================================================
      # One card for name, mineral, description etc
      # ===================================================
      card(
        selectizeInput("sample_site_id", 
                       label = "Site ID: ",
                       choices = NULL,
                       selected = NULL,
                       options = list(placeholder = "Sign in to select...")),
        p(em('Once you log in, you should see the available sample site IDs.
             If you do not see yours, please log your sample site first!')),
        numericInput("sample_id",
                     label = "Sample ID: ",
                     value = NA),
        p(em('Sample ID should be an integer. You can add a more descriptive name below.')),
        textInput("descriptive_name",
                  label = "Full Name: ",
                  value = ""),
        selectInput("material",
                    label = "Mineral/Material: ",
                    choices = c("None" = "", sample_materials),
                    selected = ""),
        # TO DO: allow multiple colors to be selected!
        selectInput("color",
                    label = "Color: ",
                    choices = c("None" = "", colors),
                    selected = ""),
        textAreaInput("description",
                      label = "Description: ",
                      value = "",
                      rows = 5,
                      resize = "vertical"),
      ),
      # ===================================================
      # Button to submit sample
      # ===================================================
      card(
        card_header("Submit Input"),
        p('Before uploading to the database, please ensure:'),
        p('1. ALL fields are filled out / options selected'),
        p('2. You are logged in and can see the green "Access Granted" 
                  confirmation'),
        actionButton("save_sample",
                     label = "Add Sample to Database",
                     style = "background-color: #E1BBE7")
      )
    )
  )
}
