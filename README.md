# Docker Lab 5

Aplikacja wykorzystuje obraz scratch połączony z Alpine minirootfs.

Aplikacja wyświetla:

* adres IP serwera
* hostname
* wersję aplikacji


## Budowa obrazu

```bash
docker build -t aplikacja-lab5 --build-arg VERSION=2.0 .
```


## Uruchomienie

```bash
docker run -d -p 8080:80 aplikacja-lab5
```


## Sprawdzenie działania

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


## HEALTHCHECK

```bash
docker ps
```

Status powinien być: `(healthy)`

## Do zadania został wykorzystany alpine-minirootfs którego należy pobrać ręcznie: https://www.alpinelinux.org/downloads/ i umieścić w folderze projektu
