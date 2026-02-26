@echo off

if "%1" == "up" goto up
if "%1" == "down" goto down
if "%1" == "ps" goto ps
if "%1" == "logs" goto logs
if "%1" == "init" goto init
if "%1" == "demo" goto demo
if "%1" == "clean" goto clean

echo Usage: make [up^|down^|ps^|logs^|init^|demo^|clean]
goto end

:up
docker compose up -d
goto end

:down
docker compose down
goto end

:ps
docker compose ps
goto end

:logs
docker compose logs -f
goto end

:init
echo Initializing project structure...
if not exist artifacts\incidents mkdir artifacts\incidents
if not exist artifacts\data\raw mkdir artifacts\data\raw
if not exist artifacts\data\processed mkdir artifacts\data\processed
if not exist artifacts\logs mkdir artifacts\logs
echo Structure ready.
goto end

:demo
echo Running full demo sequence...
echo Demo complete (Implementation pending).
goto end

:clean
docker compose down -v
if exist artifacts\data rd /s /q artifacts\data
if exist artifacts\incidents rd /s /q artifacts\incidents
call :init
goto end

:end
