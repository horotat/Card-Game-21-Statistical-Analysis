# The look of the plots and tables in statistical-analysis.qmd. No statistics here.
library(ggplot2)
library(ggiraph)  # plots that react to the mouse
library(gt)       # tables

# the look of all tables: "clean", "journal", "header", "visual" or "tinted"
table_look <- "visual"

# font: downloaded once and kept; without internet the plots use the computer's own font
plot_font <- tryCatch({ gdtools::register_gfont("Figtree"); "Figtree" }, error = function(e) "sans")
font_files <- if (plot_font == "Figtree") list(gdtools::gfontHtmlDependency("Figtree")) else NULL

ink <- "#1c1f2a"; quiet <- "#666b7a"; hairline <- "#e6e8f0"

# one colour for each thing, the same in every plot (checked for colour blindness)
NL_colours <- c(single = "#257de0", pair = "#f47230")
type_colours <- c(target = "#6a4ce2", distractor = "#8b90a0")
role_colours <- c("My teacher" = "#6a4ce2", "My parents" = "#ee7fac", "My mobile phone" = "#f2a600",
                  "My classmate" = "#00b894", "A new person" = "#d3d6e0")

theme_set(
  theme_minimal(base_size = 14, base_family = plot_font) +
    theme(
      text = element_text(colour = ink),
      axis.text = element_text(colour = quiet), axis.title = element_text(colour = quiet, size = 11),
      panel.grid.major.x = element_blank(), panel.grid.minor = element_blank(),
      panel.grid.major.y = element_line(colour = hairline, linewidth = 0.4),
      strip.text = element_text(face = "bold", hjust = 0, size = 12, colour = ink),
      legend.position = "top", legend.justification = "left", legend.title = element_text(colour = quiet, size = 11),
      panel.spacing = unit(1.6, "lines"), plot.margin = margin(6, 10, 6, 6)
    )
)

# show_plot: draw a plot that reacts to the mouse
show_plot <- function(plot, height = 4.4) {
  girafe(
    ggobj = plot, width_svg = 8, height_svg = height, dependencies = font_files,
    options = list(
      opts_tooltip(css = "background:#141a35;color:#fff;padding:8px 12px;border-radius:10px;font-family:Figtree,sans-serif;font-size:13px;line-height:1.45;", opacity = 0.97),
      opts_hover(css = "stroke:#141a35;stroke-width:2px;fill-opacity:1;"),
      opts_hover_inv(css = "opacity:0.25;"),
      opts_toolbar(saveaspng = FALSE, hidden = c("selection", "zoom", "misc")),
      opts_selection(type = "none")
    )
  )
}

# card: put a table on a white card
card <- function(table) {
  table |>
    cols_align("left", where(\(x) is.factor(x) | is.character(x)) & !matches("^p$|^paper_p|^ci$")) |>
    opt_table_font(font = list("Figtree", "Helvetica", "Arial")) |>
    tab_options(
      table.width = pct(100), table.background.color = "#ffffff", table.font.color = ink, table.font.size = px(15),
      table.border.top.style = "none", table.border.bottom.style = "none",
      heading.align = "left", heading.title.font.size = px(17), heading.title.font.weight = "bold",
      heading.subtitle.font.size = px(13), heading.border.bottom.style = "none",
      column_labels.font.size = px(12), column_labels.font.weight = "600",
      column_labels.border.top.style = "none", column_labels.border.bottom.color = "#c9cdda", column_labels.border.bottom.width = px(1),
      table_body.hlines.color = hairline, table_body.border.bottom.style = "none",
      row_group.font.weight = "bold", row_group.border.top.style = "none", row_group.border.bottom.color = hairline,
      data_row.padding = px(9), quarto.disable_processing = TRUE
    ) |>
    tab_style(cell_text(color = quiet), list(cells_column_labels(), cells_column_spanners(), cells_title("subtitle"))) |>
    as_raw_html(inline_css = FALSE) |>
    (\(x) htmltools::div(class = paste0("table-card look-", table_look), htmltools::HTML(x)))()
}

# p_text: a p-value as in a paper: .036, <.001
p_text <- function(p) ifelse(is.na(p), NA, ifelse(p < .001, "<.001", sub("^0", "", formatC(p, digits = 3, format = "f"))))

# p_mark and bar_mark: mark significant p-values, and add a small bar to an average
# each table look decides how to show them (see statistics-style.scss)
p_mark <- function(x) sprintf("<span class='%s'>%s</span>", ifelse(x == "<.001" | suppressWarnings(as.numeric(x)) < .05, "p sig", "p"), sub("<", "&lt;", x))
bar_mark <- function(x, most) sprintf("<span class='bar'><i style='width:%.0f%%'></i></span>%s", 100 * as.numeric(x) / most, x)

# dot_label: a coloured dot in front of a name
dot_label <- function(name, colours) {
  sprintf("<span style='display:inline-block;width:10px;height:10px;border-radius:50%%;background:%s;margin-right:8px'></span>%s",
          colours[as.character(name)], name)
}

# tiles: large numbers in boxes
tiles <- function(...) htmltools::div(class = "tiles", ...)
tile <- function(value, unit, label, note) {
  htmltools::div(class = "tile",
    htmltools::div(class = "value", value, htmltools::tags$small(unit)),
    htmltools::div(class = "label", label), htmltools::div(class = "note", note))
}

# card_interactive: a long table with search and pages, on a white card
card_interactive <- function(table) {
  table |>
    opt_table_font(font = list("Figtree", "Helvetica", "Arial")) |>
    tab_options(table.font.color = ink, table.font.size = px(15), column_labels.font.weight = "600") |>
    htmltools::as.tags() |>
    (\(x) htmltools::tagList(
      htmltools::div(class = paste0("table-card screen-only look-", table_look), x),
      htmltools::div(class = "print-only", card(opt_interactive(table, active = FALSE)))  # the PDF shows all rows
    ))()
}
