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
                              bslib::card_header(shiny::h3(shiny::tags$b("Welcome to the MRIQC")),),
                              bslib::card_body(
                                  shiny::tagList(
                                      shiny::tags$h5("This tool allows you to visualize acquired MRI data vs
                                      all data collected in the NNF Center for Basic Metabolic Research from October 2025 to December 2025
                                      (399 data points) or Institute of Metabolic Science from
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
                                                shiny::tags$a("Morten Dall",
                                                              href = "mailto:dall@sund.ku.dk"),
                                                ". Data provided by Disease Model Core,
                                                Institute of Metabolic Science,
                                                University of Cambridge.",
                                                shiny::tags$a("(link)",
                                                              href = "https://www.mrl.ims.cam.ac.uk/our-core-facilities/disease-model-core-dmc"))
                                  )
                              ),align = "center"
                          )
                        )),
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
