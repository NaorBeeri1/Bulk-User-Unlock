# 1st: Open a temp file in Notepad for the user to input usernames
$TempFilePath = [System.IO.Path]::GetTempFileName() + ".txt"
Start-Process "notepad.exe" $TempFilePath

# Wait for the user to save and close the Notepad file
Write-Host "Please enter the list of usernames (one per line) in the Notepad and save it before closing."
# Wait until the Notepad process closes, i.e., user finishes editing
do {
    Start-Sleep -Seconds 1
} until (-not (Get-Process | Where-Object { $_.ProcessName -eq 'notepad' }))

# 2nd: Check if the file exists, and if so, read the list of users
if (Test-Path $TempFilePath) {
    $users = Get-Content -Path $TempFilePath
} else {
    Write-Host "The Notepad file was not saved correctly. Please try again."
    exit
}

# 3rd: Loop through each user and check if their account is locked
$lockedUsers = @()
ForEach ($user in $users) {
    try {
        # Get the ADUser object and check if the account is locked
        $userObject = Get-ADUser $user -Properties LockedOut
        if ($userObject.LockedOut) {
            Write-Host "$user is currently locked."
            $lockedUsers += $user
        } else {
            Write-Host "$user is not locked."
        }
    } catch {
        Write-Host ("Error with user {0}: {1}" -f $user, $_.Exception.Message)
    }
}

# 4th: Ask the user if they want to unlock all locked accounts
$unlockChoice = Read-Host "Do you want to unlock all locked accounts? (Y/N)"

if ($unlockChoice -eq 'Y' -or $unlockChoice -eq 'y') {
    # 5th: Unlock all locked accounts
    ForEach ($user in $lockedUsers) {
        try {
            # Unlock the account
            Unlock-ADAccount -Identity $user
            Write-Host "$user has been unlocked."

            # Verify the account lock status after attempting to unlock it
            $userObject = Get-ADUser $user -Properties LockedOut
            if ($userObject.LockedOut) {
                Write-Host "$user is still locked after attempting to unlock."
            } else {
                Write-Host "$user is now unlocked."
            }
        } catch {
            Write-Host ("Failed to unlock {0}: {1}" -f $user, $_.Exception.Message)
        }
    }
} else {
    Write-Host "No accounts were unlocked."
}

# Clean up the temporary file
Remove-Item $TempFilePath
Write-Host "Process completed."