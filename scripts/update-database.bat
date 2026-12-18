@echo off
rem Adds any missing RAIL+ tables to addsdb (payments, login protection). Safe to run again: it never deletes data.
cd /d "%~dp0.."
echo Updating the addsdb database. When asked, type the booking_app database password.
psql -v ON_ERROR_STOP=1 -h localhost -U booking_app -d addsdb -f sql\adds_schema.sql -f sql\adds_login_protection.sql
if errorlevel 1 (echo. & echo Something went wrong - send Claude a screenshot of this window.) else (echo. & echo Done. Restart the app: Ctrl+C in its window, then mvn -q spring-boot:run)
pause
