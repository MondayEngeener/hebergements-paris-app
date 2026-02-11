FROM rocker/shiny-verse:4.4.0

RUN apt-get update && apt-get install -y libgdal-dev libproj-dev libudunits2-dev && rm -rf /var/lib/apt/lists/*

WORKDIR /srv/shiny-server

# Rmd
COPY hebergements_paris.Rmd .

# Shapefile (toutes les composantes)
COPY hebergement_paris.* .

RUN R -e "install.packages(c('flexdashboard','tidyquant','shinyWidgets','shinyjs','parsnip','rsample','xgboost','geojsonR','geojsonsf','sqldf','leaflet.extras','leafem','leaflegend','leaflet.providers','leafsync','crosstalk','fontawesome','shinydashboard'), dependencies=TRUE, Ncpus=2)"

RUN chmod -R 755 .

EXPOSE 3838

CMD ["R", "-e", "rmarkdown::run('hebergements_paris.Rmd', shiny_args = list(port=3838, host='0.0.0.0'))"]
