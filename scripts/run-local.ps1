# Starts RAIL+ on this laptop (http://localhost:8080/). Asks for the database password; nothing is saved.
Set-Location (Split-Path -Parent $PSScriptRoot)

$env:DB_USER = "booking_app"
$env:ADDS_DB_URL = "jdbc:postgresql://localhost:5432/addsdb"

$secure = Read-Host "Database password for booking_app" -AsSecureString
$env:DB_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
    [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure))

Write-Host "Starting RAIL+ ... open http://localhost:8080/ when the log stops. Press Ctrl+C to stop."
mvn -q spring-boot:run
