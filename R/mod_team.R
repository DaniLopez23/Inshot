#' team UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_team_ui <- function(id) {
  ns <- NS(id)
  tagList(
    bslib::card(
      bslib::card_header("Team"),
      bslib::card_body(
        p("Contenido de Team — próximamente.")
      )
    )
  )
}

#' team Server Functions
#'
#' @noRd
mod_team_server <- function(id) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns

  })
}

## To be copied in the UI
# mod_team_ui("team_1")

## To be copied in the server
# mod_team_server("team_1")
