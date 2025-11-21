
# **LS-Windows — Windows Directory Listing Script**

A Windows batch script that mimics a simplified version of the Linux `ls -lh` command.  
It lists files and folders with aligned columns, human-readable sizes, and optional directory input.

----------

## ⭐ Features

-   Identifies **directories** as `<DIR>` and files as `FILE`
    
-   Displays **human-readable sizes**:
    
    -   Bytes (`B`) for < 1 KB
        
    -   Kilobytes (`K`) for < 1 MB
        
    -   Megabytes (`M`) for ≥ 1 MB
        
-   Clean, aligned column formatting
    
-   Works with:
    
    -   No arguments → current directory
        
    -   One argument → specific directory path
        
-   Lightweight — pure Windows batch file
    
-   Can be added to **PATH** for global use
    

----------

## 📁 Files Included

-   **`ls.bat`** – The main script that performs directory listing
    
-   **`LS-Windows.msi`** – Windows installer that places the script under Program Files and adds it to PATH
    
    -   **Download latest release MSI:**  
        👉 [https://github.com/SabariKarthik-04/LS-Windows/releases/download/V1.0/LS-Windows.msi](https://github.com/SabariKarthik-04/LS-Windows/releases/download/V1.0/LS-Windows.msi)
        

----------

## 🖥 Requirements

-   Windows 10 or later
    
-   No external tools — only built-in `cmd` and batch features
    

----------

## 🚀 Usage

### **Basic**

`ls.bat` 

Lists files in the **current directory**.

### **Specific Directory**

`ls.bat "C:\Path\To\Folder"` 

### **Example Output**

```cmd
Listing files in: C:\Ls\Scripts

Type       Size       Name
----------------------------
FILE       1.8KB      ls.bat
FILE       2.3KB      README.md <DIR>    

```


## 🌍 Add to PATH (Global Use)

1.  Move `ls.bat` to a permanent location (example: `C:\Scripts`)
    
2.  Open:  
    **Control Panel → System → Advanced system settings → Environment Variables**
    
3.  Edit **Path** → Add:
    
    `C:\Scripts` 
    
4.  Restart Command Prompt.
    

Now you can run:

`ls
ls "D:\Projects"` 

----------

## 📝 Notes

-   Uses batch math to format file sizes
    
-   Shows 1 decimal place for KB and MB
    
-   Fixed column layout for readability
    
-   Pure batch — does not require Git Bash or PowerShell
    

----------

## 📦 Installer

To simplify installation, use the MSI installer built with WiX:

👉 **Download MSI:**  
[https://github.com/SabariKarthik-04/LS-Windows/releases/download/V1.0/LS-Windows.msi](https://github.com/SabariKarthik-04/LS-Windows/releases/download/V1.0/LS-Windows.msi)

This installer:

-   Places `ls.bat` under `Program Files\LS-Windows`
    
-   Adds it to the system PATH
    
-   Creates a clean uninstall entry
    

----------

## 📜 License

You may use, modify, and distribute this script for personal or professional use.
