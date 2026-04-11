# Docker Lab 6

Rozszerzenie zadania z laboratorium 5 z wykorzystaniem klucza i tokenu utworzonego w trakcie zajęć.
Aplikacja zbudowana przy użyciu:

* wieloetapowego Dockerfile
* mechanizmu BuildKit
* klonowania repozytorium przez SSH
* serwera Nginx

Aplikacja wyświetla:

* adres IP serwera
* hostname
* wersję aplikacji

## Obraz Docker (GHCR)
Dostępny na ghcr.io/leprex24/pawcho6:lab6
Powiązany z github, jest publiczny i powiązany z repozytorium pawcho6

## Budowa obrazu

```bash
$env:DOCKER_BUILDKIT=1
docker build --ssh default -t pawcho6:lab6 .
```


## Uruchomienie

```bash
docker run -d -p 8080:80 ghcr.io/leprex24/pawcho6:lab6
```


## Sprawdzenie działania
Przeglądarka:
```bash
http://localhost:8080
```
lub:
```bash
curl http://localhost:8080
```
Przykładowy wynik:
```bash
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lab 5</title>
</head>
<body>
    <p>IP: 127.0.0.1</p>
    <p>Nazwa serwera: buildkitsandbox</p>
    <p>Wersja: 2.0</p>

</body>
</html>
```

## Wykorzystanie SSH w Dockerfile

Repozytorium jest klonowane podczas builda za pomocą:
```bash
RUN --mount=type=ssh \
git clone git@github.com:Leprex24/pawcho6.git .
```
### Do poprawnego działania wymagane jest:

* skonfigurowane SSH
* uruchomiony ssh-agent
* użycie flagi --ssh podczas build


## HEALTHCHECK

```bash
docker ps
```

Status powinien być: `(healthy)`

## Do zadania został wykorzystany alpine-minirootfs którego należy pobrać ręcznie: https://www.alpinelinux.org/downloads/ i umieścić w folderze projektu
