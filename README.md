# Laptop System Details Collector

A PowerShell script that collects and displays real-time information about your laptop's system resources, including RAM usage, CPU performance, and running processes.

## Overview

This script provides detailed insights into your system's resource consumption by analyzing:
- **Memory (RAM)**: Total, used, available RAM and top consuming processes
- **CPU**: Processor information, cores, and CPU-intensive processes
- **Running Processes**: Complete list of all active processes with their resource usage

## Features

✓ Real-time system resource monitoring  
✓ Color-coded output for easy reading  
✓ Human-readable memory formatting (MB, GB)  
✓ All running processes with detailed metrics  
✓ Continuous monitoring mode with customizable refresh rates  
✓ Windows-native PowerShell implementation  

## Installation

1. Download the script: `Get-LaptopDetails.ps1`
2. Place it in your desired directory (e.g., `C:\Users\<YourUsername>\scripts\`)
3. No additional dependencies required (uses built-in Windows PowerShell cmdlets)

## Usage

### Basic Single Run
Execute the script once to get a snapshot of current system state:

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Path\To\Get-LaptopDetails.ps1"
```

**Output:** Displays system overview, RAM info, CPU info, and all running processes, then exits.

---

### Continuous Monitoring Mode
Run the script continuously with automatic refresh at specified intervals:

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Path\To\Get-LaptopDetails.ps1" -Continuous
```

**Default behavior:** Refreshes every 5 seconds  
**Exit:** Press `Ctrl+C` to stop monitoring

---

### Custom Refresh Interval
Monitor system with a custom refresh interval (in seconds):

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Path\To\Get-LaptopDetails.ps1" -Continuous -IntervalSeconds 10
```

**Parameters:**
- `-IntervalSeconds 10` = Refresh every 10 seconds
- `-IntervalSeconds 2` = Refresh every 2 seconds
- `-IntervalSeconds 30` = Refresh every 30 seconds

---

## Script Parameters

### `-Continuous` (Optional Switch)
- **Type:** Boolean flag
- **Default:** Off (single run mode)
- **Effect:** Enables continuous monitoring with screen refresh
- **Usage:** `-Continuous`

### `-IntervalSeconds` (Optional Integer)
- **Type:** Numeric value (seconds)
- **Default:** 5 seconds
- **Range:** Any positive integer
- **Effect:** Sets the refresh interval in continuous mode
- **Usage:** `-IntervalSeconds 10`

---

## Output Sections

### 1. System Overview
```
========== LAPTOP SYSTEM DETAILS ==========
Time: 2026-02-19 22:56:26
===========================================
```
Displays the script execution timestamp and system details header.

### 2. Memory (RAM) Information
```
========== MEMORY (RAM) INFORMATION ==========
Total RAM:     15.72 GB
Used RAM:      8.16 GB (51.9%)
Available RAM: 7.56 GB

--- Top Processes by Memory Usage ---
Process Name              PID Memory (MB) % of Total RAM
```

**What it shows:**
- **Total RAM:** Complete amount of installed memory
- **Used RAM:** Memory currently in use with percentage
- **Available RAM:** Free memory available for applications
- **Top Processes:** First 20 processes consuming most memory

### 3. CPU Information
```
========== CPU INFORMATION ==========
Processor:      12th Gen Intel(R) Core(TM) i7-1260P
Physical Cores: 12
Logical Cores:  16

--- CPU Usage (Last 100ms) ---
Total CPU Time (all processes): 677.98 seconds

--- Top Processes by CPU Usage ---
Process Name      PID CPU Time (s)
```

**What it shows:**
- **Processor:** Your CPU model and generation
- **Physical Cores:** Actual processor cores
- **Logical Cores:** Total threads (including hyperthreading)
- **Total CPU Time:** Cumulative CPU time across all processes
- **Top Processes:** First 20 processes using most CPU time

### 4. All Running Processes
```
========== ALL RUNNING PROCESSES ==========

Process Name                      PID Memory (MB) % RAM CPU Time (s)
```

**What it shows:**
- **Process Name:** Application or system process name
- **PID:** Process ID (unique identifier)
- **Memory (MB):** RAM used by process in megabytes
- **% RAM:** Percentage of total system RAM
- **CPU Time (s):** Total CPU seconds consumed

---

## Examples

### Example 1: Quick System Check
```powershell
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1"
```
Perfect for a quick snapshot of current resource usage.

### Example 2: Monitor for 2 Minutes
```powershell
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1" -Continuous -IntervalSeconds 5
```
Continuously monitors every 5 seconds. Run for ~2 minutes then press Ctrl+C to stop.

### Example 3: Slow Monitoring for Extended Sessions
```powershell
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1" -Continuous -IntervalSeconds 30
```
Refreshes every 30 seconds, useful for longer monitoring sessions without screen clutter.

### Example 4: Export Results to File
```powershell
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1" | Out-File "system_report.txt"
```
Captures output to a text file for later review or archival.

---

## Interpreting the Results

### High Memory Usage
If you see certain processes consuming large amounts of RAM:
- **Chrome/Edge browsers:** Multiple tabs consume significant memory
- **Visual Studio/IDEs:** Large projects and intellisense use memory
- **Video/Photo editors:** Media applications require substantial RAM

### High CPU Usage
Processes with high CPU time values:
- **SearchHost/SearchIndexer:** Windows search indexing
- **MsMpEng:** Windows Defender scanning
- **Browser processes:** Heavy web pages or video playback
- **System services:** Background updates or maintenance

### Memory Compression
The "Memory Compression" process:
- **Purpose:** Windows automatically compresses less-used memory
- **Normal:** Expected to use some RAM
- **Benefit:** Frees up memory without disk access

---

## Tips & Tricks

### 1. Create a Shortcut
Create a batch file (`RunSystemMonitor.bat`) for easy execution:
```batch
@echo off
powershell -ExecutionPolicy Bypass -File "C:\Path\To\Get-LaptopDetails.ps1" -Continuous -IntervalSeconds 5
pause
```

### 2. Schedule Regular Checks
Use Windows Task Scheduler to run the script at specific times:
- Set trigger: Daily at 9:00 AM
- Set action: Run PowerShell script
- Output: Redirect to log file for trend analysis

### 3. Save Monitoring Sessions
Capture monitoring data for analysis:
```powershell
$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1" | Out-File "report_$timestamp.txt"
```

### 4. Monitor Specific Application
Sort output by process name to find a specific app's memory/CPU usage:
```powershell
powershell -ExecutionPolicy Bypass -File "Get-LaptopDetails.ps1" | findstr "chrome"
```

---

## Requirements

- **Operating System:** Windows 10 or Windows 11
- **PowerShell:** Version 5.0 or later (built-in on modern Windows)
- **Permissions:** Standard user account (admin recommended for accurate CPU percentages)
- **Dependencies:** None (uses Windows built-in cmdlets)

## Troubleshooting

### Script Won't Run - "ExecutionPolicy" Error
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
Then try running the script again.

### Script Won't Run - "Cannot Find File"
- Ensure the file path is correct
- Use absolute path (full path from drive letter)
- Avoid paths with spaces unless enclosed in quotes

### Missing Process Information
- Some system processes may not display CPU time (normal behavior)
- Run as Administrator for more detailed metrics
- Some kernel processes are intentionally hidden from Get-Process

### High Memory Reading
- The script shows actual memory used, not pagefile usage
- Memory Compression may show unexpected values (expected behavior)
- Refresh interval affects data collection timing

---

## Performance Impact

- **Single Run:** Minimal impact (~1-2 seconds execution time)
- **Continuous Mode:** Negligible CPU overhead (~1-2%)
- **Memory Usage:** Script itself uses <10 MB
- **Disk I/O:** None (all data from RAM)

---

## Common Use Cases

| Scenario | Command |
|----------|---------|
| Quick system check | `Get-LaptopDetails.ps1` |
| Find memory hogs | `Get-LaptopDetails.ps1 -Continuous -IntervalSeconds 5` |
| Monitor game performance | `Get-LaptopDetails.ps1 -Continuous -IntervalSeconds 2` |
| Background monitoring | `Get-LaptopDetails.ps1 -Continuous -IntervalSeconds 30` |
| Save to report | `Get-LaptopDetails.ps1 \| Out-File report.txt` |

---

## Limitations

- CPU percentage shown as accumulated time (not real-time %)
- Some kernel processes may not be visible
- Network I/O and disk I/O not included (focus on RAM/CPU)
- GPU usage not displayed (CPU/RAM only)

---

## License

This script is provided as-is for personal use. Feel free to modify and distribute.

---

## Changelog

### Version 1.0 (2026-02-19)
- Initial release
- RAM monitoring with process breakdown
- CPU information and process sorting
- All running processes listing
- Continuous monitoring mode
- Color-coded output

---

## Support & Feedback

For issues or suggestions:
1. Check the **Troubleshooting** section above
2. Verify script parameters are correct
3. Ensure PowerShell is up to date
4. Run as Administrator if metrics seem incomplete

---

## Related Commands

```powershell
# View top 10 memory consumers
Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 10

# View top 10 CPU consumers
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10

# Export process list to CSV
Get-Process | Export-Csv processes.csv

# Monitor in real-time with native tool
Get-Process | Sort-Object WorkingSet -Descending | Format-Table -AutoSize
```
