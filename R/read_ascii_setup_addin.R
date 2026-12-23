#' @title
#' Launch an RStudio addin to select options for read_ascii_setup()
#' @description
#' Launch an RStudio addin to select options for read_ascii_setup().
#' The addin needs the shiny, miniUI and rstudioapi packages. They are
#' not installed with asciiSetupReader; install them with
#' \code{install.packages(c("shiny", "miniUI", "rstudioapi"))}.
#' @return
#' read_ascii_setup() code to console with options based on user input
#' @export
#' @examples
#' if (interactive()) {
#'   read_ascii_setup_addin()
#' }
read_ascii_setup_addin <- function() {
  check_addin_packages()

  ui <- miniUI::miniPage(

    ## Your UI items go here.
    miniUI::miniTabstripPanel(
      miniUI::miniTabPanel(miniUI::gadgetTitleBar("Read fixed-width ASCII file using SPSS or SAS Setup file"),
                           miniUI::miniContentPanel(
                             shiny::fillRow(
                               shiny::fillCol(
                                 shiny::textInput("new_data_name", label = shiny::h5("Select data name")),
                                 shiny::fluidRow(shiny::column(3, shiny::verbatimTextOutput("new_data_name"))),
                                 shiny::fileInput("data", label = shiny::h5("Data file input (.txt or .dat)")),
                                 shiny::fluidRow(shiny::column(4, shiny::verbatimTextOutput("data"))),
                                 shiny::fileInput("setup", label = shiny::h5("Setup file input (.sps or .sas)")),
                                 shiny::fluidRow(shiny::column(4, shiny::verbatimTextOutput("setup")))),
                               shiny::fillCol(
                                 shiny::checkboxInput("value_labels", label = shiny::h5("Use value labels"),
                                                      value = TRUE),
                                 shiny::checkboxInput("clean_names", label = shiny::h5("Use clean names"),
                                                      value = TRUE),
                                 shiny::checkboxInput("coerce_numeric", label = shiny::h5("Coerce numeric columns"),
                                                      value = TRUE),
                                 shiny::textInput("columns", label = shiny::h5("Select columns"),
                                                  placeholder = "Optional - select specific columns")
                               ))
                           )
      )
    )
  )

  # Server code for the gadget.
  server <- function(input, output, session) {

    shiny::observeEvent(input$done, {
      shiny::req(input$data)
      shiny::req(input$setup)
      shiny::req(input$new_data_name)

      if (input$columns == "") {
        select_columns_temp <- "NULL"
      } else {
        select_columns_temp <- input$columns
      }

      data_path <- input$data$name
      data_path <- gsub("\\\\", "/", data_path)
      setup_path <- input$setup$name
      setup_path <- gsub("\\\\", "/", setup_path)

      rstudioapi::sendToConsole(paste0(input$new_data_name,
                                       " <- read_ascii_setup(data = '",
                                       data_path,
                                       "', setup_file = '",
                                       setup_path,
                                       "', use_value_labels = ",
                                       input$value_labels,
                                       ", use_clean_names = ",
                                       input$clean_names,
                                       ", select_columns = ",
                                       select_columns_temp,
                                       ", coerce_numeric = ",
                                       input$coerce_numeric, ")"))

      shiny::stopApp()
    })
  }

  # Use a modal dialog as a viewr.
  viewer <- shiny::dialogViewer("Ascii Setup Reader")
  shiny::runGadget(ui, server, viewer = viewer)
}

# The addin needs shiny, miniUI and rstudioapi. They are in Suggests, so
# that installing asciiSetupReader doesn't install shiny. Stops with an
# error naming the missing ones and the line that installs them.
check_addin_packages <- function() {
  needed  <- c("shiny", "miniUI", "rstudioapi")
  missing <- needed[!vapply(needed, is_installed, logical(1))]
  if (length(missing) == 0) return(invisible(TRUE))

  quoted <- paste0('"', missing, '"')
  if (length(missing) == 1) {
    install_line <- paste0("install.packages(", quoted, ")")
    packages     <- paste("the", missing, "package, which is not installed.",
                          "Install it with:")
  } else {
    install_line <- paste0("install.packages(c(",
                           paste(quoted, collapse = ", "), "))")
    packages     <- paste("the",
                          paste(missing[-length(missing)], collapse = ", "),
                          "and", missing[length(missing)],
                          "packages, which are not installed.",
                          "Install them with:")
  }
  abort("missing_packages", "The addin needs ", packages, "\n",
        install_line)
}

# Whether a package is installed. A function of its own so tests can mock it.
is_installed <- function(pkg) requireNamespace(pkg, quietly = TRUE)
