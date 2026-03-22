#Korzystamy z obrazu bazowego ubuntu w najnowszej wersji
FROM ubuntu:latest as base

#Dane autora - nazwisko i email
LABEL maintainer="Grzywacz s101570@pollub.edu.pl"

#Aktualizacja systemu i instalacja Apache za pomocą łączenia komend && żeby uwtorzyć jedną warstw 
#rm -rf czyszczenie list pakietów aby zmniejszyć rozmiar obrazu
FROM base as build
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y apache2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

#kopiowanie strony do domyslnego folderu Apache
COPY index.html /var/www/html/index.html

#infomrajca o porcie
EXPOSE 80

#uruchomienie serwera Apache w tle
ENTRYPOINT ["apache2ctl"]
CMD ["-D", "FOREGROUND"]

