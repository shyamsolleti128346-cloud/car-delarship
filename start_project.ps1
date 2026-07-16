$nodeBin = "C:\Users\shyam\node_portable\node-v20.12.2-win-x64"

Write-Host "Starting Backend server in a new window..."
Start-Process powershell -ArgumentList "-NoExit", "-Command", "`$env:Path = '$nodeBin;' + `$env:Path; cd 'C:\Users\shyam\OneDrive\Desktop\Car Delarship\backend'; npm run dev"

Write-Host "Starting Frontend server in a new window..."
Start-Process powershell -ArgumentList "-NoExit", "-Command", "`$env:Path = '$nodeBin;' + `$env:Path; cd 'C:\Users\shyam\OneDrive\Desktop\Car Delarship\frontend'; npm run dev"

Write-Host "Both servers have been launched!"
