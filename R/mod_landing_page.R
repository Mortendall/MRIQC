#' landing_page UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_landing_page_ui <- function(id) {
  ns <- NS(id)
  tagList(
      bslib::layout_columns(
          row_heights = c(3,6,3),
          col_widths = c(3,6,3),
          shiny::column(12),
          shiny::column(12,
                        shiny::tagList(
                          bslib::card(
                              style = "margin-top: 70px;",
                              bslib::card_header(shiny::h3(shiny::tags$b("Welcome to the MRIQC")),
                                                 align = "center"),
                              bslib::card_body(
                                  shiny::tagList(
                                      shiny::tags$h6("This tool allows you to visualize acquired MRI data vs
                                      all data collected in the NNF Center for Basic Metabolic Research from October 2025 to December 2025
                                      (700 data points) or Institute of Metabolic Science from
                                      University of Cambridge (3,274 data points)"),
                                      shinyWidgets::actionBttn(
                                          inputId = ns("start"),
                                          label = "Begin",
                                          style = "jelly"
                                      ),
                                      shiny::h6("This work was developed at the ",
                                                shiny::tags$a("NNF Center for Basic Metabolic Research",
                                                                                                href = "https://cbmr.ku.dk/"),
                                                ". For feedback please contact ",
                                                shiny::tags$a("Morten Dall.",
                                                              href = "mailto:dall@sund.ku.dk"),
                                                shiny::tags$br(),shiny::tags$br(),
                                                "Data and calculations provided by Daniel Hart
                                                and Hannah Mannering, ",
                                                shiny::tags$a("Disease Model Core, ",
                                                              href = "https://www.mrl.ims.cam.ac.uk/our-core-facilities/disease-model-core-dmc")
                                  ,"Institute of Metabolic Science,
                                                University of Cambridge.
                                  Current version 1.0.1  (13th of March 2026)")

                              ),align = "center"
                          ),
                          bslib::accordion(
                              bslib::accordion_panel(
                                title = "Funding",
                                shiny::tagList(
                                    shiny::h6("The Novo Nordisk Foundation Center for Basic Metabolic Research is an independent research center at the
                                                     University of Copenhagen, partially funded by an unrestricted donation from the Novo Nordisk Foundation NNF23SA0084103"),
                                    shiny::tags$br(),
                                    shiny::h6("The Disease Model Core of Cambridge University is funded by Medical Research Council (MRC, MC_UU_00039, MC_UU_00014)
                                              and the Wellcome Trust (226800/Z/22/Z, 208363/Z/17/Z)")

                                ),align = "center"
                              ),open = FALSE,

                          ),
                          shiny::img(src = "www/CBMR + KU MINI LOGO_RED.png"),
                          shiny::img(src = "www/DMC logo.jpg",
                                     height = "50%",
                                     width = "50%"),
                          shiny::img(src = "www/IMS-MRL_logo_2024.jpg"),
                          shiny::img(src = "www/IMES new logo.jpeg.jpg"),
                          shiny::img(src  ="www/MRC_MDU_Cambridge_RGB.png"),
                          shiny::img(src = "www/NNF.png"),
                          shiny::img(src = "www/wellcome-logo-black (1).png",
                                     width = "50%",
                                     height = "50%")

                        ))),
          shiny::column(12)
      )
  )
}

#' landing_page Server Functions
#'
#' @noRd
mod_landing_page_server <- function(id, parentsession){
  moduleServer(id, function(input, output, session){
    ns <- session$ns



    shiny::observeEvent(
        input$start,{
            shiny::updateTabsetPanel(
                session = parentsession,
                inputId = "inTabset",
                selected = "mri"
            )
        }
    )
  })
}

## To be copied in the UI
# mod_landing_page_ui("landing_page_1")

## To be copied in the server
# mod_landing_page_server("landing_page_1")
