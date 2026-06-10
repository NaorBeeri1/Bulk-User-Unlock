# Bulk User Unlock

A highly targeted Active Directory administration utility designed to safely audit and clear locked domain user accounts in batch sequences. 

Leveraging native Windows Notepad staging files, the tool filters input sets to identify locked entities, prompts the administrator for targeted confirmation, and re-verifies account states dynamically after clearing locks.

## Features
* **Notepad Staging Input:** Launches an isolated temporary text canvas for pasting raw batches of targeted domain account usernames.
* **Pre-flight Audit Assessment:** Automatically checks the `LockedOut` property of each entry via Active Directory pipeline queries, tracking only confirmed locked accounts into a dynamic processing array.
* **Interactive Confirmation Control:** Halts execution for an administrative decision prompt before pushing clearing changes down to domain controller objects.
* **Post-Unlock Verification:** Programmatically queries account flags immediately following the clearing sequence to verify whether the lock status was successfully mitigated or remains restricted by active policy mechanisms.
* **Resource Cleanup:** Dynamically drops temporary text file instances from system storage matrices upon runtime completion.

## Prerequisites
* **Windows OS** with PowerShell 5.1+
* **RSAT Active Directory Tools** installed (`ActiveDirectory` module)
* **Administrative Privileges** sufficient to clear locks on targeted domain directory objects.

## Usage
1. Execute the script in an elevated PowerShell terminal console.
2. In the temporary Notepad instance that launches automatically, input your target account identifier set (one entry per line).
3. Save and exit Notepad to trigger the pre-flight lock verification pass.
4. Review the console summary listing the active status of each user, then input `Y` to authorize bulk unlocking.
5. Monitor real-time validation logs ensuring state corrections were completed.
