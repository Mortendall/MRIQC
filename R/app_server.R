#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_server <- function(input, output, session) {
    dataobject <- shiny::reactiveValues()
    parentsession <- session
    mod_landing_page_server("landing_page_1", parentsession)
    mod_QC_visualizer_server("QC_visualizer_1", parentsession, dataobject)


}
