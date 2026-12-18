$scriptname = "wpdftool"
$CompileParams = @{
        Root = "$PWD\$scriptname.ps1" # Root script to package. This is the main entry point for the package. 
        OutputPath = "$PWD\packaged" # The output directory for the packaging process. 
        Package = @{
            Enabled = $true # Whether to package as an executable. 
            Obfuscate = $false # Whether to obfuscate the resulting executable. 
            HideConsoleWindow = $true # Whether to hide the console window.  Only valid for console applications.
            # The target .NET Framework version. You will need the .NET Developer Pack for this version installed on your machine.
            # If target PowerShell 7, you can also use netcoreapp31 here 
            DotNetVersion = 'v4.6.2'
            #DotNetVersion = 'v9.0.306'			
            FileVersion = '1.0.1.1' # The output file version
            FileDescription = 'SPO MS Form Questions - Production version' # The output file description
            ProductName = 'form' # The output file product name
            ProductVersion = '1.0.1.0' # The output file product version.
            Copyright = '(C) Robert.Tucker@ing.com' # The output file copyright
            RequireElevation = $false # Whether to require elevation when running the executable. Only valid for console applications. 
            ApplicationIconPath = "$PWD\pdftool.ico" # The path to the application icon to use for the executable. 
            PackageType = 'Console' # The type of executable to generate. Valid values are Service or Console. 
            ServiceName = "" # The name of the service if the package type is Service. 
            ServiceDisplayName = "" # The display name of the service if the package type is Service. 
            HighDPISupport = $false  # Whether to enable high DPI support for WinForm applications
            PowerShellArguments = '' # Sets the arguments for the PowerShell process that is hosted within the executable. You can use arguments like -NoExit, -ExecutionPolicy and -NoProfile.
            Platform = 'x64' # Sets the architecture of the executable. Can be either 'x86' or 'x64'
            PowerShellVersion = 'Windows PowerShell' # You can specify Windows PowerShell or PowerShell 7 or later versions version (e.g. 7.0.0)            
			#PowerShellVersion = '5.1' # You can specify Windows PowerShell or PowerShell 7 or later versions version (e.g. 7.0.0)
            RuntimeIdentifier = 'win-x64' # You can specify other runtimes like linux-x64 (See .NET Core runtime identifiers)
            DisableQuickEdit = $false # Disables the quick edit mode on windows console apps
            Resources = [string[]]@() # Resources to embed in the output executable
            Host = 'Default' # The PowerShell Host to use. can also use 'Default' for current built in .NET
            Lightweight = $false # Removes WPF and WinForm support in PowerShell 7 executables.
        }
        Bundle = @{
            Enabled = $true # Whether to bundle multiple PS1s into a single PS1. Always enabled when Package is enabled. 
            Modules = $true # Whether to bundle modules into the package
        }
    }
	
# Update the version number in the compile package according to the prior prompts.
#$CompileParams["Package"]["FileVersion"] = $Global:NewVersion.ToString()
#$CompileParams["Package"]["ProductVersion"] = $Global:NewVersion.ToString() 

merge-script -Config $CompileParams

write-host "Getting and code signing with the certificate....." # $codeCertificate

# Sign the PowerShell script
# PARAMETERS:
# FilePath - Specifies the file path of the PowerShell script to sign, eg. C:\ATA\myscript.ps1.
# Certificate - Specifies the certificate to use when signing the script.
# TimeStampServer - Specifies the trusted timestamp server that adds a timestamp to your script's digital signature. Adding a timestamp ensures that your code will not expire when the signing certificate expires.

$codeCertificate = Get-ChildItem -Path Cert:\currentuser\My\78CAA3F4418E5D57FB1136321B4F8279A1824CEA #2025-2026 ING Signing Cert thumbprint
Set-AuthenticodeSignature -FilePath "C:\Users\WF34DF\OneDrive - ING\Documents\GitHub\work\PDFTool\PDFTool\packaged\$scriptname.exe" -Certificate $codeCertificate -HashAlgorithm("SHA256") -TimeStampServer http://timestamp.digicert.com
