
# Windows Directory Listing Script

  

This is a Windows batch script that mimics a simplified version of the Linux `ls -lh` command. It lists files and directories in a specified folder (or the current folder by default), showing their type, size, and name in aligned columns.

  

---

  

## Features

  

- Lists **directories** with `<DIR>` and files with `FILE`.

- Shows **human-readable sizes**:

- Bytes (`B`) for files < 1 KB

- Kilobytes (`K`) for files < 1 MB

- Megabytes (`M`) for larger files

- Columns are aligned for easy reading

- Optionally specify a directory as an argument; defaults to the current directory.

- Can be added to PATH for global usage.

  

---

  

## Files

  

-  `ls.bat` — the main batch script.

  

---

  

## Requirements

  

- Windows OS (tested on Windows 10+)

- No additional tools required.

  

---

  

## Usage

  

1.  **Copy the script** to a folder of your choice.

  

2.  **Open Command Prompt** in that folder (or anywhere).

  

3.  **Run the script**:

  

```cmd
ls.bat
```

This will list files in the current directory.

List a specific directory by passing it as an argument:
```cmd
ls.bat "C:\Path\To\Directory"
```
**Example Output**
```
Listing files in: C:\Ls\Scripts

Type       Size       Name
----------------------------
FILE       1.8KB      ls.bat
FILE       2.3KB      README.md
<DIR>      -          sample
```

Files show their size in B, KB, or MB.

  

## Adding to PATH for Global Usage

  

To make ls.bat usable from any folder in Command Prompt:

  

Move ls.bat to a permanent folder, e.g., C:\Scripts.

  

Add the folder to your system PATH:

  

Press Win + R, type sysdm.cpl, and hit Enter.

  

Go to the Advanced tab → Environment Variables.

  

Under System variables, find Path and click Edit.

  

Click New and add the folder path (e.g., C:\Scripts).

  

Click OK to save changes.

  

Restart Command Prompt to apply the changes.

  

Now you can run the script from any folder:

  ```cmd
ls.bat
ls.bat "D:\Projects"
```
  

## Notes

  

The script uses batch integer math to calculate sizes and shows 1 decimal place for KB and MB.

  

Column widths are fixed to keep output aligned.

  

This is purely a Windows batch solution; it does not require Git Bash or Linux tools.

  



## License



  

You can use and modify this script freely for personal or professional purposes.