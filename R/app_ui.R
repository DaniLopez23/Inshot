#' The application User-Interface
#'
#' @param request Internal parameter for `{shiny}`.
#'     DO NOT REMOVE.
#' @import shiny
#' @importFrom bslib page_navbar nav_panel bs_theme
#' @noRd
app_ui <- function(request) {
  tagList(
    # Leave this function for adding external resources
    golem_add_external_resources(),
    # Your application UI logic
    bslib::page_navbar(
      title = "InShot",
      theme = bslib::bs_theme(version = 5),
      bslib::nav_panel(
        title = "Overview",
        mod_overview_ui("overview_1")
      ),
      bslib::nav_panel(
        title = "Team",
        mod_team_ui("team_1")
      ),
      bslib::nav_panel(
        title = "Player",
        mod_player_ui("player_1")
      ),
      bslib::nav_panel(
        title = "Shot Map",
        mod_shotmap_ui("shotmap_1")
      )
    )
  )
}

#' Add external Resources to the Application
#'
#' This function is internally used to add external
#' resources inside the Shiny application.
#'
#' @import shiny
#' @importFrom golem add_resource_path activate_js favicon bundle_resources
#' @noRd
golem_add_external_resources <- function() {
  add_resource_path(
    "www",
    app_sys("app/www")
  )

  tags$head(
    favicon(),
    bundle_resources(
      path = app_sys("app/www"),
      app_title = "Inshot"
    )
    # Add here other external resources
    # for example, you can add shinyalert::useShinyalert()
  )
}
