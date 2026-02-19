# PowerShell Script to Collect Laptop Details
# Gathers RAM, CPU usage, and running processes with resource consumption
# Run as Administrator for best results

param(
    [switch]$Continuous,
    [int]$IntervalSeconds = 5
)

# Color output function
function Write-ColorOutput {
    param(
        [string]$Message,
        [string]$Color = "White"
    )
    Write-Host $Message -ForegroundColor $Color
}

# Function to format bytes to human readable format
function Format-Bytes {
    param([long]$Bytes)
    
    if ($Bytes -lt 1KB) { return "$Bytes B" }
    elseif ($Bytes -lt 1MB) { return [math]::Round($Bytes / 1KB, 2).ToString() + " KB" }
    elseif ($Bytes -lt 1GB) { return [math]::Round($Bytes / 1MB, 2).ToString() + " MB" }
    else { return [math]::Round($Bytes / 1GB, 2).ToString() + " GB" }
}

# Function to get system memory information
function Get-MemoryInfo {
    Write-ColorOutput "`n========== MEMORY (RAM) INFORMATION ==========" -Color "Cyan"
    
    # Get memory info from WMI
    $mem = Get-CimInstance Win32_OperatingSystem
    $totalRAM = $mem.TotalVisibleMemorySize * 1KB
    $freeRAM = $mem.FreePhysicalMemory * 1KB
    $usedRAM = $totalRAM - $freeRAM
    $usedPercent = [math]::Round(($usedRAM / $totalRAM) * 100, 2)
    
    Write-Host "Total RAM:     $(Format-Bytes $totalRAM)"
    Write-Host "Used RAM:      $(Format-Bytes $usedRAM) ($usedPercent%)"
    Write-Host "Available RAM: $(Format-Bytes $freeRAM)"
    
    Write-ColorOutput "`n--- Top Processes by Memory Usage ---" -Color "Yellow"
    
    # Get processes sorted by memory usage
    Get-Process | Sort-Object WorkingSet -Descending | Select-Object -First 20 | `
        Format-Table -AutoSize @(
            @{Name="Process Name"; Expression={$_.ProcessName}},
            @{Name="PID"; Expression={$_.Id}},
            @{Name="Memory (MB)"; Expression={[math]::Round($_.WorkingSet / 1MB, 2)}},
            @{Name="% of Total RAM"; Expression={[math]::Round(($_.WorkingSet / $totalRAM) * 100, 2)}}
        )
}

# Function to get CPU information
function Get-CPUInfo {
    Write-ColorOutput "`n========== CPU INFORMATION ==========" -Color "Cyan"
    
    # Get CPU info
    $cpuInfo = Get-CimInstance Win32_Processor | Select-Object -First 1
    $cpuName = $cpuInfo.Name
    $cpuCores = $cpuInfo.NumberOfCores
    $cpuLogical = $cpuInfo.NumberOfLogicalProcessors
    
    Write-Host "Processor:      $cpuName"
    Write-Host "Physical Cores: $cpuCores"
    Write-Host "Logical Cores:  $cpuLogical"
    
    # Get CPU usage - using performance counter or process-based calculation
    Write-ColorOutput "`n--- CPU Usage (Last 100ms) ---" -Color "Yellow"
    
    # Calculate CPU usage from processes
    $processes = Get-Process | Where-Object {$_.CPU} | Sort-Object CPU -Descending
    
    if ($processes) {
        $totalCPU = ($processes | Measure-Object -Property CPU -Sum).Sum
        Write-Host "Total CPU Time (all processes): $([math]::Round($totalCPU, 2)) seconds"
    }
    
    Write-ColorOutput "`n--- Top Processes by CPU Usage ---" -Color "Yellow"
    
    # Show top processes by CPU time
    Get-Process | Where-Object {$_.CPU} | Sort-Object CPU -Descending | Select-Object -First 20 | `
        Format-Table -AutoSize @(
            @{Name="Process Name"; Expression={$_.ProcessName}},
            @{Name="PID"; Expression={$_.Id}},
            @{Name="CPU Time (s)"; Expression={[math]::Round($_.CPU, 2)}}
        )
}

# Function to get all running processes
function Get-AllProcessesDetail {
    Write-ColorOutput "`n========== ALL RUNNING PROCESSES ==========" -Color "Cyan"
    Write-ColorOutput "`nListing all running processes sorted by memory usage...`n" -Color "Yellow"
    
    $mem = Get-CimInstance Win32_OperatingSystem
    $totalRAM = $mem.TotalVisibleMemorySize * 1KB
    
    Get-Process | Sort-Object WorkingSet -Descending | `
        Format-Table -AutoSize @(
            @{Name="Process Name"; Expression={$_.ProcessName}},
            @{Name="PID"; Expression={$_.Id}},
            @{Name="Memory (MB)"; Expression={[math]::Round($_.WorkingSet / 1MB, 2)}},
            @{Name="% RAM"; Expression={[math]::Round(($_.WorkingSet / $totalRAM) * 100, 2)}},
            @{Name="CPU Time (s)"; Expression={[math]::Round($_.CPU, 2)}}
        )
}

# Function to get system overview
function Get-SystemOverview {
    Write-ColorOutput "`n========== LAPTOP SYSTEM DETAILS ==========" -Color "Green"
    Write-ColorOutput "Time: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -Color "Green"
    Write-ColorOutput "===========================================" -Color "Green"
}

# Main execution
function Main {
    do {
        Clear-Host
        
        Get-SystemOverview
        Get-MemoryInfo
        Get-CPUInfo
        Get-AllProcessesDetail
        
        if ($Continuous) {
            Write-ColorOutput "`n[INFO] Refreshing in $IntervalSeconds seconds... Press Ctrl+C to exit" -Color "Magenta"
            Start-Sleep -Seconds $IntervalSeconds
        } else {
            break
        }
    } while ($Continuous)
    
    Write-ColorOutput "`n[INFO] Script execution completed." -Color "Green"
}

# Run the main function
Main
