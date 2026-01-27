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
      bslib::layout_column_wrap(width = 1/2,
                          bslib::card(
                            bslib::card_header(
                                shiny::h4("Upload data"),align = "center"
                            ),
                            bslib::card_body(
                                shiny::tagList(
                                    shiny::fileInput(
                                        inputId = ns("uploadfile"),
                                        label = "upload an exported xlsx sheet. It is important
                                        you keep all the original columns in it",
                                        multiple = F,
                                        accept = c(".xlsx", ".XLSX")
                                    ),
                                    shiny::actionButton(
                                        inputId = ns("sample"),
                                        label = "Load test data",
                                        width = "50%"
                                    ),
                                    shiny::radioButtons(
                                        inputId = ns("dataset"),
                                        choices = c("CBMR","Cambridge"),
                                        selected = "CBMR",
                                        label = "Select background dataset"
                                    )
                                )
                            )
                        ),
                          bslib::card(
                              bslib::card_header(
                                  shiny::h4("(Fat+Lean)/BW vs. BW")),
                              bslib::card_body(
                                  plotly::plotlyOutput(
                                      outputId = ns("fat_lean_bw")
                                  )
                              ),
                              align = "center"
                          ),
                          bslib::card(
                              bslib::card_header
                              (shiny::h4("Lean vs BW")),
                              bslib::card_body(
                                  plotly::plotlyOutput(
                                      outputId = ns("lean")
                                  )
                              ),
                              align = "center"
                          ),bslib::card(
                              bslib::card_header(
                                  shiny::h4("Fat vs BW")
                              ),
                              bslib::card_body(
                                  plotly::plotlyOutput(
                                      outputId = ns("fat")
                                  )
                              ),
                              align = "center"
                          ))

  )
}

#' QC_visualizer Server Functions
#'
#' @noRd
mod_QC_visualizer_server <- function(id, parentsession, dataobject){
  moduleServer(id, function(input, output, session){
    ns <- session$ns

    #####Upload xlsx file with data####
    shiny::observeEvent(
        input$uploadfile,{
            ext <- tools::file_ext(input$uploadfile)
            ext <- tolower(ext)
            req(file)
            validate(need(ext == "xlsx",
                          "Please upload an xlsx file"))
            raw_data <- readxl::read_xlsx(input$uploadfile$datapath)

            if (all(
                c(
                    "RecNumber",
                    "Label",
                    "Fat",
                    "Lean",
                    "FreeWater",
                    "TotalWater",
                    "TimeDateDura",
                    "Accumulation",
                    "Weight",
                    "Comments"
                ) %in% colnames(raw_data)
            )) {


                raw_data <- raw_data |>
                    dplyr::mutate(`(Fat+Lean)/BW`= (Fat+Lean)/Weight)
                dataobject$user_data <- raw_data
                shiny::showNotification("Data succesfully uploaded")
            }
            else{
                shinyWidgets::sendSweetAlert(
                    title = "Error in upload",
                    text = "Uploaded file has wrong headers - are you sure you
                    uploaded the right file?",
                    type = "error"
                )
            }
        }
    )

    #####Load sample data####

    shiny::observeEvent(
        input$sample,{
            dataobject$user_data <- readRDS(here::here("data/sample_data.rds"))|>
                dplyr::mutate(`(Fat+Lean)/BW`= (Fat+Lean)/Weight)
        }
    )

    #####(fat+lean)/BW plot####

    output$fat_lean_bw <- plotly::renderPlotly({
        req(dataobject$user_data)

    #assemble dataset
    user_data <- dataobject$user_data|>
        dplyr::mutate(user_data = "user_data")
    if(input$dataset == "CBMR"){
        background_data <- dataobject$cbmr |>
            dplyr::mutate(user_data = "background")

    }
    else{
        background_data <- dataobject$cambridge|>
            dplyr::mutate(user_data = "background")
    }

    plotting_data <- dplyr::bind_rows(
        background_data,
        user_data)

    plotly::plot_ly(
        data = plotting_data,
        x = ~Weight,
        y = ~ `(Fat+Lean)/BW`,
        color = ~user_data,
        colors = c("grey", "black"),
        text  =~Label,
        type = "scatter",
        mode = "markers",
        hovertemplate = paste('Label: <b>%{text}</b>',
                                               '<br>(Fat+Lean)/BW %{y}<br>',
                                               'BW: %{x}',
                                               '<extra></extra>')) |>
        plotly::layout(title = "(Fat+Lean)/BW",
                       xaxis = list(title = "Body Weight"),
                       yaxis = list(title = "(Fat+Lean)/BW"),
                       showlegend = F
        )
    })

    #####fatplot####

    output$fat<- plotly::renderPlotly({
        req(dataobject$user_data)

        #assemble dataset
        user_data <- dataobject$user_data|>
            dplyr::mutate(user_data = "user_data")
        if(input$dataset == "CBMR"){
            background_data <- dataobject$cbmr |>
                dplyr::mutate(user_data = "background")

        }
        else{
            background_data <- dataobject$cambridge|>
                dplyr::mutate(user_data = "background")
        }

        plotting_data <- dplyr::bind_rows(
            background_data,
            user_data)

        plotly::plot_ly(
            data = plotting_data,
            x = ~Weight,
            y = ~ Fat,
            color = ~user_data,
            colors = c("grey", "black"),
            text  =~Label,
            type = "scatter",
            mode = "markers",
            hovertemplate = paste('Label: <b>%{text}</b>',
                                  '<br>Fat %{y}<br>',
                                  'BW: %{x}',
                                  '<extra></extra>')) |>
            plotly::layout(title = "Fat vs BW",
                           xaxis = list(title = "Body Weight"),
                           yaxis = list(title = "Fat"),
                           showlegend = F
            )
    })

    #####lean plot####

    output$lean <- plotly::renderPlotly({
        req(dataobject$user_data)

        #assemble dataset
        user_data <- dataobject$user_data|>
            dplyr::mutate(user_data = "user_data")
        if(input$dataset == "CBMR"){
            background_data <- dataobject$cbmr |>
                dplyr::mutate(user_data = "background")

        }
        else{
            background_data <- dataobject$cambridge|>
                dplyr::mutate(user_data = "background")
        }

        plotting_data <- dplyr::bind_rows(
            background_data,
            user_data)

        plotly::plot_ly(
            data = plotting_data,
            x = ~Weight,
            y = ~ Lean,
            color = ~user_data,
            colors = c("grey", "black"),
            text  =~Label,
            type = "scatter",
            mode = "markers",
            hovertemplate = paste('Label: <b>%{text}</b>',
                                  '<br>Lean %{y}<br>',
                                  'BW: %{x}',
                                  '<extra></extra>')) |>
            plotly::layout(title = "Lean vs BW",
                           xaxis = list(title = "Body Weight"),
                           yaxis = list(title = "Lean vs BW"),
                           showlegend = F
            )
    })



  })
}

