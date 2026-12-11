<#
  dot-vol.ps1 -- set the volume of the default output device (the Dot).
  On a Bluetooth A2DP speaker this sends AVRCP absolute volume to the Dot,
  so it changes the Dot's real volume. No login, pure Bluetooth.
  Usage:  powershell -ExecutionPolicy Bypass -File dot-vol.ps1 -Percent 40
#>
param(
  [Parameter(Mandatory=$true)][ValidateRange(0,100)][int] $Percent
)
$code = @"
using System;
using System.Runtime.InteropServices;
[ComImport, Guid("BCDE0395-E52F-467C-8E3D-C4579291692E")] class MMDeviceEnumerator { }
[Guid("A95664D2-9614-4F35-A746-DE8DB63617E6"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
interface IMMDeviceEnumerator {
  int EnumAudioEndpoints(int dataFlow, int dwStateMask, out IntPtr ppDevices);
  int GetDefaultAudioEndpoint(int dataFlow, int role, out IMMDevice ppDevice);
}
[Guid("D666063F-1587-4E43-81F1-B948E807363F"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
interface IMMDevice {
  int Activate(ref Guid iid, int dwClsCtx, IntPtr pActivationParams, [MarshalAs(UnmanagedType.IUnknown)] out object ppInterface);
}
[Guid("5CDF2C82-841E-4546-9722-0CF74078229A"), InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
interface IAudioEndpointVolume {
  int RegisterControlChangeNotify(IntPtr n);
  int UnregisterControlChangeNotify(IntPtr n);
  int GetChannelCount(out int c);
  int SetMasterVolumeLevel(float l, Guid ctx);
  int SetMasterVolumeLevelScalar(float l, Guid ctx);
  int GetMasterVolumeLevel(out float l);
  int GetMasterVolumeLevelScalar(out float l);
}
public class DotVol {
  public static void Set(int percent) {
    var en = (IMMDeviceEnumerator)(new MMDeviceEnumerator());
    IMMDevice dev; en.GetDefaultAudioEndpoint(0, 1, out dev);
    Guid iid = typeof(IAudioEndpointVolume).GUID;
    object o; dev.Activate(ref iid, 1, IntPtr.Zero, out o);
    ((IAudioEndpointVolume)o).SetMasterVolumeLevelScalar(percent / 100f, Guid.Empty);
  }
}
"@
Add-Type -TypeDefinition $code
[DotVol]::Set($Percent)
Write-Host "Dot volume set to $Percent%"
