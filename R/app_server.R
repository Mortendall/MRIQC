#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_server <- function(input, output, session) {
    dataobject <- shiny::reactiveValues()
    dataobject$cbmr <- arrow::read_parquet(here::here("data/background_data.parquet")) |>
        dplyr::select("RecNumber",
                      "Label",
                      "Fat",
                      "Lean",
                      "FreeWater",
                      "TotalWater",
                      "TimeDateDura",
                      "Accumulation",
                      "Weight",
                      "Comments") |>
        dplyr::mutate(`(Fat+Lean)/BW`= (Fat+Lean)/Weight)
    dataobject$cambridge <- arrow::read_parquet(here::here("data/cambridge_data.parquet"))
    parentsession <- session
    mod_landing_page_server("landing_page_1", parentsession)
    mod_QC_visualizer_server("QC_visualizer_1", parentsession, dataobject)


}
