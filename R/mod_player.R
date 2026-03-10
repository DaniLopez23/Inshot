#' player UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_player_ui <- function(id) {
  ns <- NS(id)
  tagList(
    bslib::card(
      bslib::card_header("Player"),
      bslib::card_body(
        p("Contenido de Player — próximamente.")
      )
    )
  )
}

#' player Server Functions
#'
#' @noRd
mod_player_server <- function(id) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns

  })
}

## To be copied in the UI
# mod_player_ui("player_1")

## To be copied in the server
# mod_player_server("player_1")
