library(tidyverse)

 xlsx_files <- fs::dir_ls( path = here::here("data-raw/20251215_all_files/"),
                       recurse = TRUE,
                       type = "file",
                       regexp= "(?i)\\.xlsx$") |>
     dplyr::tibble(file_path = _) |>
     dplyr::mutate(folder = fs::path_dir(file_path),
             file_name = fs::path_file(file_path)) |>
     dplyr::filter(!stringr::str_starts(file_name, "~\\$"))

#data_files <- fs::dir_ls(here::here("data-raw/Excel_files_byDec25/"), recurse = T)


 data_files_list <- purrr::map(xlsx_files$file_path,
                               ~readxl::read_xlsx(.))
 data_files_list_mod <- purrr::map2(data_files_list,
                                    names(data_files_list),
                                   ~dplyr::mutate(.x, ID = .y))

data_files_long <- dplyr::bind_rows(data_files_list)

#some users forgot comma - attempt to fix
data_files_modified <- data_files_long |>
    dplyr::mutate(Weight =
                      dplyr::case_when(
                          Weight>100~
                              Weight/10,
                          .default = Weight
                          )
                      ) |>
    dplyr::filter(Weight != 0)

ggplot2::ggplot(data_files_modified,
                ggplot2::aes(x = Weight, y = Fat))+ggplot2::geom_point()
ggplot2::ggplot(data_files_modified,
                ggplot2::aes(x = Weight, y = Lean))+ggplot2::geom_point()
ggplot2::ggplot(data_files_modified,
                ggplot2::aes(x = Weight,
                             y = (Fat+Lean)/Weight))+
    ggplot2::geom_point()

arrow::write_parquet(x = data_files_modified,
                     here::here("data/background_data.parquet"),
                     )

#compare with manual extraction

data_files_manual <- fs::dir_ls(here::here("data-raw/Excel_files_byDec25/"), recurse = T)

data_files_list_manual <- purrr::map(data_files_manual,
                              ~readxl::read_xlsx(.))

data_files_manual_long <- dplyr::bind_rows(data_files_list_manual)

data_files_modified_manual <- data_files_manual_long |>
    dplyr::filter(Weight != 0 & Weight<100)

arrow::write_parquet(x = data_files_modified_manual,
                     here::here("data/background_data_manual.parquet"),
)

#data from Cambridge

sheets <- readxl::excel_sheets(here::here("data-raw/EchoMR_data.xlsx"))
sheets <- sheets[3:19]

data_cambridge <- purrr::map(sheets,
                             ~readxl::read_xlsx(here::here("data-raw/EchoMR_data.xlsx"),
                                    sheet = .)) |>
    dplyr::bind_rows() |>
    dplyr::select(Fat,Lean,FreeWater,TotalWater,Weight, TimeDateDura,
                  `(Fat+Lean)/BW`,`(Fat+Lean+FreeWater)/BW`)

arrow::write_parquet(data_cambridge,
                     here::here("data/cambridge_data.parquet"))
