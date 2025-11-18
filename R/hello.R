
library(shiny)
library(ggplot2)

# Función que genera la gráfica de barras
barplot_func <- function() {
  datos <- data.frame(
    categoria = c("A", "B", "C", "D"),
    valores = c(10, 23, 15, 8)
  )

  ggplot(datos, aes(x = categoria, y = valores)) +
    geom_bar(stat = "identity", fill = "tomato") +
    theme_minimal() +
    labs(title = "Gráfica de Barras",
         x = "Categoría",
         y = "Valor")
}

# Interfaz
ui <- fluidPage(
  titlePanel("Gráfica de Barras en Shiny"),
  plotOutput("barplot")
)

# Servidor
server <- function(input, output) {
  output$barplot <- renderPlot({
    barplot_func()
  })
}

# Ejecutar la app
shinyApp(ui = ui, server = server)
