#' QC_visualizer UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_QC_visualizer_ui <- function(id) {
  ns <- NS(id)
  tagList(
      bslib::layout_columns(
            shiny::column(12,
                          bslib::card(
                            bslib::card_header(
                                "Upload data"
                            ),
                            bslib::card_body(
                                shiny::tagList(
                                    shiny::downloadButton(
                                        outputId = ns("template"),
                                        label = "Download template",
                                        style = "width:50%"

                                    ),
                                    shiny::fileInput(
                                        inputId = ns("uploadfile"),
                                        label = "upload a filled out template",
                                        multiple = F,
                                        accept = ".xlsx"
                                    ),
                                    shiny::uiOutput(
                                        outputId = ns("data_success")
                                    )
                                )
                            )
                        ),
                          bslib::card(
                              bslib::card_header(
                                  "(Fat+Lean)/BW vs. BW"),
                              bslib::card_body(
                                  shiny::uiOutput(
                                      outputId = ns("fat")
                                  )
                              )
                          )),
            shiny::column(12,
                          bslib::card(
                              bslib::card_header
                              ("Lean vs BW"),
                              bslib::card_body(
                                  shiny::uiOutput(
                                      outputId = ns("comparison")
                                  )
                              )
                          ),bslib::card(
                              bslib::card_header(
                                  "Fat vs BW"
                              ),
                              bslib::card_body(
                                  shiny::uiOutput(
                                      outputId = ns("fat")
                                  )
                              )
                          )))

  )
}

#' QC_visualizer Server Functions
#'
#' @noRd
mod_QC_visualizer_server <- function(id, parentsession, dataobject){
  moduleServer(id, function(input, output, session){
    ns <- session$ns

  })
}

## To be copied in the UI
# mod_QC_visualizer_ui("QC_visualizer_1")

## To be copied in the server
# mod_QC_visualizer_server("QC_visualizer_1")
