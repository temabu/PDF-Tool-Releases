<#____   ____   _____   _____              _                                                                           
 |  _ \ |  _ \ |  ___| |_   _|___    ___  | |                                                                          
 | |_) || | | || |_      | | / _ \  / _ \ | |                                                                          
 |  __/ | |_| ||  _|     | || (_) || (_) || |                                                                          
 |_|__  |____/ |_|    __ |_| \___/  \___/ |_|                     _        ____                 _     _____       _  _ 
 |  _ \  _ __  ___   / _|  ___  ___  ___ (_)  ___   _ __    __ _ | | ___  |  _ \   ___   _ __  | |_  |  ___|__ _ (_)| |
 | |_) || '__|/ _ \ | |_  / _ \/ __|/ __|| | / _ \ | '_ \  / _` || |/ __| | | | | / _ \ | '_ \ | __| | |_  / _` || || |
 |  __/ | |  | (_) ||  _||  __/\__ \\__ \| || (_) || | | || (_| || |\__ \ | |_| || (_) || | | || |_  |  _|| (_| || || |
 |_|    |_|   \___/ |_|   \___||___/|___/|_| \___/ |_| |_| \__,_||_||___/ |____/  \___/ |_| |_| \__| |_|   \__,_||_||_|
                                                                                                                       
Copyright [2024] [Robert S Tucker <t e m a b u @ g m a i l . c o m>]

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

Summary:
The PDF Tool provides an interface to the popular open source library QPDF.  It provides the following basic functions for PDF files:

- extract or remove pages from, or insert pages to, 
- combine or merge files
- rotate pages
- watermark files (both overlay and underlay)

Using the tool is straight forward.  Once installed the QPDF files are located under the installation directory.  On the settings page you should not have to change the path to QPDF once you install it. However you will need to optionally create and/or select the folder used for the outputs of actions you run from this tool.  Do so on the settings tab.

Effectively, select a file, or files, under each functional tab and configure the task using the options presented.  When you are happy, hit GO! Result files are copied to the output folder specified in settings.
NB: When selecting pages, the odd|even and x options for page selection are not currently supported.
#>

The current version is "v1.3.11.0"

Releases
v1.000 2024-11-12	-	First release - all major functional elements in place.
v1.001 2024-11-15	-	Small updates on destination folder
v1.002 2024-11-20	-	Install approach changed to powershell script only.
v1.003 2024-11-22	-	Install approach changed to unzip and install - much less user intervention required.
v1.004 2024-11-22	-	Better handling of splashscreen runspace and logo - its cleaned up.
v1.005 2024-11-23	-	Small bug fixing (thanks Mark Smit!)
v1.006 2024-11-23	-	Small bug fixing (thanks Mark Smit!)
v1.0.0.7 2024-01-19	-	Small bugs 
v1.1.0.2 2024-01-22	-	Published 2024 Final
v1.1.1.2 2024-02-02	-	PoC Distribution Version
v1.3.3.1 2024-04-22	-	PDF tool WPF version release 1.3
v1.3.4.1 2024-05-06	-	popup help messages added
v1.3.5.0 2024-05-24	-	Small bugs fixed and log tab added
v1.3.6.0 2024-06-01	-	Attachments tab and bug fixes
v1.3.7.0 2024-06-13	-	Added attachment extraction.
v1.3.9.0 2024-08-05	-	Added simple options and file selection option.
v1.3.10.0 2024-09-11	-	Added Simplification options
v1.3.11.0 2025-01-06	-	First release of 2025!

Changelog
v1.001 -	Added default destination folder as My Documents if configured destination folder not selected.
v1.002 -	Created PS script to get the files and install to Apps folder.  You only need to download and unzip the app file and then run the script file.  ING internal only.
v1.003 -	Added desktop shortcut and pdftool form icon
v1.004 -	Cleaner powershell runspace mnanagement and relative access to splashscreen logo
v1.0.0.7 -	Small bugs (thanks Mark Smit!) fixed in numbering and file naming handling odd characters & new version numbering
v1.1.0.2	-	This version should be the first release candidate.
v1.1.1.2	-	This is the single file PoC version
v1.3.3.1	-	PDF tool WPF version release 1.3
v1.3.4.1	-	With popups and architecture for more use of popups
v1.3.5.0	-	Log tab allows all messages to be saved. Updated a few bugs and potential pitfalls.
v1.3.5.1	-	Bug fixes, folder output access upon completion.
v1.3.6.0	-	Added attachments tab (add and remove attachments), fixed various small bugs and logic and rewrote FileDetails routines.
v1.3.7.0 	-	Introduced simple options.
v1.3.9.0 	-	Added simple options and file selection option.
v1.3.10.0 	-	Simple options for most of the tabs. Select on settings page.
v1.3.11.0	-	Bug fixes around viewing selected files.

#>
#=======================================================================================================================
Installation

Download "PDFTool.exe" software installation to your Downloads or Documents directory or another specific folder.  Double click the file to begin the installation.
the default installation directory is listed below, and I would advise you keep this location.

The installation will create two directories in your Onedrive documents space in a folder call "Apps"
--C:\Users\<userid>\OneDrive - ING\Documents\Apps"
	-- "C:\Users\<userid>\OneDrive - ING\Documents\Apps\Professionals-Dont-Fail"
	-- "C:\Users\<userid>\OneDrive - ING\Documents\Apps\qpdf-11.8.0-msvc64"
	
NB: qpdf version numbers may change or be different for your version

The installation will create a set of files and directories:
For executable version deployment only - 
-- wpdftool.exe			- the main powershell execution file

For powershell script version deployment only - [OLD - NOT SUPPORTED ANY MORE]
-- pdftool.ps1			- the main powershell execution file
-- runpdftool.cmd		- starts the main powershell script with minimal fuss

For all deployments - 
-- pdfsettings.json		- saves file location settings and metrics.  Created at first runtime.
-- README.TXT			- this file
-- pdftool.icon			- used for the desktop shortcut
-- LICENSE				- Apache 2.0 license
-- Templates\
	-- set of PDF watermark files used in the overlay/underlay section of the tool. Do not or modify delete these.
	-- ING Powerpoint template with blank background. If you use this template file for your presentations, the underlay/overlay will work better.
-- Test Examples\
	-- some test PDF files for you to play with
	
For powershell script version deployment only -  [OLD - NOT SUPPORTED ANY MORE]	
-- assembly\
	-- two DLL's used in the windows form splashscreen presentation and animation

For powershell script version deployment only -  [OLD - NOT SUPPORTED ANY MORE]
[optional] You can set your powershell execution policy.  This is not required to run the tool.
With Windows: Start-Run-"powershell"
At the powershell prompt type: "set-executionpolicy unrestricted -scope currentuser"
Choose Y for [Y]es to All
exit

Execution - All releases.

On your desktop, double click the "pdftool" red icon.
NB: You will get a small window showing briefly and the PDF tool will then start after a few seconds.
For all errors please report them here: https://forms.microsoft.com/e/EcjWGYu3MV

Job Processing - Error Codes

0 no errors or warnings were found
1 not used
2 errors were found; the file was not processed e.g. file was not processed.
3 warnings were found without errors - e.g. file was processed but there was a warning only - no error. 
