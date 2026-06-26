# Helium GPU Toggle

A simple Windows batch script to quickly switch the GPU preference for the Helium browser between:

- NVIDIA High Performance GPU
- Integrated (Power Saving) GPU

This saves you from opening **Settings → System → Display → Graphics** every time you want to change the GPU.

## How it works

The script updates the Windows registry entry located at:

```text
HKEY_CURRENT_USER\Software\Microsoft\DirectX\UserGpuPreferences
```

for the Helium executable:

```text
C:\Users\heykay47\AppData\Local\imput\Helium\Application\chrome.exe
```

It automatically detects the current setting and toggles it.

## Usage

1. Download the batch script.
2. Double-click it.
3. Restart Helium after the script finishes.

Run it again whenever you want to switch GPUs.

## Requirements

- Windows 10 or Windows 11
- Helium browser installed
- No administrator privileges required

## License

MIT
