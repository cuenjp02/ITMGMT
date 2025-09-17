# Script: Create-FoldersWithSubfolders.ps1
# Purpose: Create folders and subfolders at a specified location

# Define the root path where folders will be created
$RootPath = "C:\IT\Projects"

# Define the folders and their subfolders
$FolderStructure = @{
    "Infrastructure" = @("Servers", "Networking", "Storage")
    "Applications"   = @("Development", "Testing", "Production")
    "Security"       = @("Policies", "Audits", "Logs")
    "Backups"        = @("Daily", "Weekly", "Monthly")
    "Reports"        = @("Financial", "Operational", "Compliance")
    "ChangeManagementControl" = @("Templates", "Folder2", "Folder3")
    "CorrectiveAction" = @("Templates", "Folder2", "Folder3")
    "DisasterRecovery" = @("Folder1", "Folder2", "Folder3")
    "Staff" = @("JobDescriptions", "Reviews", "FeedQuestionaries")
    "PlayBook" = @("Backups", "AfterHourSupport", "Folder3")
    "Inventory" = @("Infrastructure", "Department", "Folder3")
    "Training" = @("Certifications", "Policies", "Process")
    "Presentations" = @("Folder1", "Folder2", "Folder3")
    "Policies" = @("Folder1", "Folder2", "Folder3")
    "Development" = @("Folder1", "Folder2", "Folder3")
    "AUT" = @("Folder1", "Folder2", "Folder3")
    "ERP" = @("Munis", "MSSQL", "SSRS")
}

# Create the root path if it doesn't exist
if (-not (Test-Path -Path $RootPath)) {
    Write-Host "Creating root directory: $RootPath"
    New-Item -ItemType Directory -Path $RootPath | Out-Null
}

# Loop through the folder structure
foreach ($Folder in $FolderStructure.Keys) {
    $MainPath = Join-Path -Path $RootPath -ChildPath $Folder
    
    # Create main folder if not exists
    if (-not (Test-Path -Path $MainPath)) {
        Write-Host "Creating folder: $MainPath"
        New-Item -ItemType Directory -Path $MainPath | Out-Null
    }
    else {
        Write-Host "Folder already exists: $MainPath"
    }
    
    # Create subfolders
    foreach ($SubFolder in $FolderStructure[$Folder]) {
        $SubPath = Join-Path -Path $MainPath -ChildPath $SubFolder
        if (-not (Test-Path -Path $SubPath)) {
            Write-Host "  Creating subfolder: $SubPath"
            New-Item -ItemType Directory -Path $SubPath | Out-Null
        }
        else {
            Write-Host "  Subfolder already exists: $SubPath"
        }
    }
}

Write-Host "Folder and subfolder creation process completed."
