#' shotmap UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_shotmap_ui <- function(id) {
  ns <- NS(id)
  tagList(
    bslib::card(
      bslib::card_header("Shot Map"),
      bslib::card_body(
        p("Contenido de Shot Map — próximamente.")
      )
    )
  )
}

#' shotmap Server Functions
#'
#' @noRd
mod_shotmap_server <- function(id) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns

  })
}

## To be copied in the UI
# mod_shotmap_ui("shotmap_1")

## To be copied in the server
# mod_shotmap_server("shotmap_1")
