# Script: Create-Folders.ps1
# Purpose: Create a set of folders at a specified location

# Define the root path where folders will be created
$RootPath = "C:\IT\Projects"

# Define the list of folders you want to create
$Folders = @(
    "ChangeManagementControl",
    "CorrectiveAction",
    "DisasterRecovery",
    "Staff",
    "Reports",
    "PlayBook",
    "Applications",
    "Inventory",
    "Training",
    "Presentations"
    
)

# Create the root path if it doesn't exist
if (-not (Test-Path -Path $RootPath)) {
    Write-Host "Creating root directory: $RootPath"
    New-Item -ItemType Directory -Path $RootPath | Out-Null
}

# Loop through each folder and create it if it doesn’t exist
foreach ($Folder in $Folders) {
    $FullPath = Join-Path -Path $RootPath -ChildPath $Folder
    
    if (-not (Test-Path -Path $FullPath)) {
        Write-Host "Creating folder: $FullPath"
        New-Item -ItemType Directory -Path $FullPath | Out-Null
    }
    else {
        Write-Host "Folder already exists: $FullPath"
    }
}

Write-Host "Folder creation process completed."
