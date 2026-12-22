samplesite_ui <- function() {
  tabPanel(
    title = "Sample Site",
    value = "sample_site",
    
    layout_columns(
      col_widths = 6,
      
      # ===================================================
      # Name Information for Sample Site
      # ===================================================
      card(
        card_header("Identification"),
        textInput("site_name", 
                  label = "Name: ", 
                  value = ""),
        textInput("site_id", 
                  label = "ID: ",
                  value = ""),
        p(em('The ID should be a 2-5 letter identifier that will be used 
                  as a prefix when naming samples collected at this site')),
        textInput("mining_district",
                  label = "Mining District Name: ",
                  value = "")
      ),
      
      # ===================================================
      # City/County/State/Country
      # ===================================================
      card(
        card_header("Administrative Location"),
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
                       options = list(placeholder = "Type to search countries...")),
        p(em("County/State fields can be left blank as appropriate"))
      ),
      # ===================================================
      # Lat/lon for sample site
      # ===================================================
      card(
        card_header('Precise Location'),
        p(em("Enter coordinates manually or click a location on the map")),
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
      # ===================================================
      # Geologic context
      # ===================================================
      card(
        card_header("Geology"),
        radioButtons("hosttype",
                     label = "Host Rock Type",
                     choices = list("Sedimentary" = 0, "Igneous" = 1, "Metamorphic" = 2),
                     selected = ""),
        selectInput("host",
                    label = "Host Rock(s): ",
                    choices = host_rocks,
                    multiple = TRUE),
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
      # ===================================================
      # Mining history (if applicable)
      # ===================================================
      card(
        card_header("Mining History"),
        selectInput("commodities",
                    label = "Primary Commodities: ",
                    choices = minerals_and_metals,
                    multiple = TRUE),
        numericInput("operational",
                     label = "Last Operational (year): ",
                     value = ""),
        textInput("operator",
                  label = "Operated By: ",
                  value = ""),
        radioButtons("public",
                     label = "Public or Private Access?",
                     choices = list("Public" = 1, "Private" = 0),
                     selected = ""),
        textInput("owner",
                  label = "Owned By: ",
                  value = "")
      ),
      # ===================================================
      # Button to submit sample site
      # ===================================================
      card(
        card_header("Submit Input"),
        p('Before uploading to the database, please ensure:'),
        p('1. ALL fields are filled out (except county/state if non-US). 
                  Where information is unknown, please indicate as such'),
        p('2. You are logged in and can see the green "Access Granted" 
                  confirmation'),
        actionButton("save_sample_site",
                     label = "Add Sample Site to Database",
                     style = "background-color: #E1BBE7")
      )
    )
  )
}
