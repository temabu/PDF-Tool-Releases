<#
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

#>

##########################################################################
# Current Release: - update this when you want to increment the major    # 
# and minor (1st and 2nd component).                                     #
$Version = "v1.3.11.0"

# Set variable below to $true if you want to set the version value       #
# below taken literally.                                                 #
# Otherwise it will only increment build number (3rd component)          #
$setthereleasenumber = $false
$newrelease = "v1.4"
##########################################################################

<#
    # for the next time see here: https://powerintheshell.com/2015/10/21/psgui-powershell-raiseevent/
    $WPFmultifileinsert.RaiseEvent((New-Object -TypeName System.Windows.RoutedEventArgs -ArgumentList $([System.Windows.Controls.Button]::ClickEvent, $CheckedMultiFileEventHandler)))
#>

#---------------------- Load WPF Form
#Your XAML goes here :)
# --- Popups for each tab
$popup1 = '<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupsettings" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Welcome to the PDF Tool!" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Welcome to the PDF tool. The tool which provides you with time saving PDF manipulation capabilities."/><LineBreak/><Run Foreground="Blue" FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="On the first screen you need to select the default source and destination folders when processing files.  Some initial defaults have been selected which are your default Documents folder.   Please change as required."/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="You will also need to select the location of the qpdf.exe file.  With a default installation, this is located in the Apps folder under your default documents folder and the path is already added."/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="If this is blank, please browse for the bin folder in an installation of qpdf to selected the qpdf.exe."/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="Closepopup_settings" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup2 = '<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupInsert" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Insert and Extract Tab" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Here you have two options:"/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Where you can select a single file and choose to extract individual pages as a combined file, or as individual pages.  You may also optionally copy the source PDF with the selected pages removed."/><LineBreak/><LineBreak/><Run Text="2. Where you can select a second file, and select pages from that file to insert into the first file at the start, end or after a specific page.  you may also, optionally, copy the second source file with those pages removed."/><LineBreak/><Run/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_insert" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup3 = '<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupmerge" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Merge Files" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Here you have one simple and one advanced option:"/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Where you can select up to 5 files which can be merged into a single file in a a particular order that you choose."/><LineBreak/><LineBreak/><Run Text="2. Where you can select a folder of PDF files (and optionally all subfolders) which can all be merged into a single file based on a particular sort order using file attributes."/><LineBreak/><Run/><LineBreak/><Run Text="NB: With many files, the opportunity for errors is higher, but if they are only warnings, then the job may still complete successfully."/><LineBreak/><Run/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_merge" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup4 ='<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popuprotate" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Rotate Pages in a File" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Here you have one simple option:"/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Where you can select a file where you can then select individual pages to rotate."/><LineBreak/><LineBreak/><Run Text="The rotation is angle is always calculated clockwise, so 90 will rotate the page 90 degrees clockwise."/><LineBreak/><Run/><LineBreak/><Run Text="To rotate a page 90 degrees anticlockwise, choose 270 as the angle."/><LineBreak/><Run/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_rotate" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup5 ='<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupwatermark" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Watermark Files" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Here you have one simple option:"/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Where you can select a file where you can then select to apply an overlay or underlay watermark with a specific notification title."/><LineBreak/><LineBreak/><Run Text="Typically you would use the overlay option for documents with many images as the underlay option would likely be hidden under the images.  For documents with mostly text, if you have not applied a background, then underlay would always be best."/><LineBreak/><LineBreak/><Run Text="For PowerPoint files, these are typically in landscape orientation.  Be aware though, the PPT needs to have been created with no solid background applied within the PowerPoint template."/><LineBreak/><Run/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_watermark" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup6 ='<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupmultifile" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Multi-File Options (Advanced)" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="With multi-file operating on one or more folders, care must be taken. "/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="On the merge tab, you may combine multiple files into a single compound file based on attribute order."/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Here you can insert one or more pages into multiple files in a folder structure.  If you choose to insert somewhere in the middle of a document, those files with fewer pages than the target will be skipped."/><LineBreak/><LineBreak/><Run Text="2. In addition, you can also apply the same watermark across all files."/><LineBreak/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_multifile" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup7 = '<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupmessage" Height="198" Width="332">
    <Grid Background="LightYellow">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="51*"/>
            <ColumnDefinition Width="204*"/>
            <ColumnDefinition Width="76*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="87"/>
            <RowDefinition Height="52.04"/>
        </Grid.RowDefinitions>
        <Border BorderBrush="Black" BorderThickness="2" Background="LightYellow" Grid.ColumnSpan="3" Grid.RowSpan="4" Margin="0,0,0,-7"/>
        <Border x:Name="msgcolour" Grid.Column ="2" Grid.Row ="2" Background="LightYellow" Grid.RowSpan="1" HorizontalAlignment="Center" Width="65" Height="85" Margin="0,1,0,1"/>
        <Border Grid.Row="1" Grid.ColumnSpan="3" Background="Lightblue" Margin="6,0,6,0"/>
        <StackPanel Grid.ColumnSpan="3" HorizontalAlignment="Left" Height="32" Grid.Row="1" VerticalAlignment="Center" Width="330">
            <TextBlock x:Name="MessageTitle" Height="24" Margin="0,2,0,0" TextWrapping="Wrap" Text="Operational Messages" Width="227" TextAlignment="Center" FontWeight="Bold" FontSize="18" HorizontalAlignment="Center"/>
        </StackPanel>
        <StackPanel Grid.Column="2" HorizontalAlignment="Center" Height="78" Grid.Row="2" VerticalAlignment="Center" Width="76">
            <Viewbox Grid.Column="1" HorizontalAlignment="center" Height="60" Margin="3,9,5,0" Grid.Row="3" Width="60" OpacityMask="#FFD91D1D" Panel.ZIndex="99">
                <Canvas xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" x:Name="msgcanvas" Width="24" Height="24">
                    <Path x:Name="Messageicon" Fill="Black" Data="M15,12H17V17H15V12M15,18H17V20H15V18M23,16A7,7 0 0,1 16,23C13.62,23 11.5,21.81 10.25,20H3C1.89,20 1,19.1 1,18V6C1,4.89 1.89,4 3,4H9L11,6H19A2,2 0 0,1 21,8V11.1C22.24,12.36 23,14.09 23,16M16,11A5,5 0 0,0 11,16A5,5 0 0,0 16,21A5,5 0 0,0 21,16A5,5 0 0,0 16,11Z" Panel.ZIndex="5" HorizontalAlignment="Center" VerticalAlignment="center" />
                </Canvas>
            </Viewbox>
        </StackPanel>
        <StackPanel HorizontalAlignment="Center" Height="85" Grid.Row="2" VerticalAlignment="Center" Width="204" Grid.Column="1">
            <TextBlock x:Name="MessageArea" TextWrapping="Wrap" Height="82" Margin="0,4,5,0" Foreground="Black" HorizontalAlignment="Left" Text="&lt;Message will appear here&gt;" Width="204" TextAlignment="Center"/>
        </StackPanel>
        <StackPanel HorizontalAlignment="Left" Height="41" Grid.Row="3" Grid.ColumnSpan="3" VerticalAlignment="Center" Width="311" Margin="10,0,0,0">
            <Button x:Name="ClosePopup_message" Content="Close" Height="31" Width="118" Margin="0,5,0,0" Background="#FFBEBEBE" HorizontalAlignment="Center"/>
        </StackPanel>
    </Grid>
</Window>'
$popup8 = '<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupjobdonefolder" Height="198" Width="332">
    <Grid Background="LightYellow">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="51*"/>
            <ColumnDefinition Width="204*"/>
            <ColumnDefinition Width="76*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="87"/>
            <RowDefinition Height="52.04"/>
        </Grid.RowDefinitions>
        <Border BorderBrush="Black" BorderThickness="2" Background="LightYellow" Grid.ColumnSpan="3" Grid.RowSpan="4" Margin="0,0,0,-7"/>
        <Border Grid.Column ="2" Grid.Row ="2" Background="LightYellow" Grid.RowSpan="1" HorizontalAlignment="Center" Width="65" Height="85" Margin="0,1,0,1"/>
        <Border Grid.Row="1" Grid.ColumnSpan="3" Background="Lightblue" Margin="6,0,6,0"/>
        <StackPanel Grid.ColumnSpan="3" HorizontalAlignment="Left" Height="32" Grid.Row="1" VerticalAlignment="Center" Width="330">
            <TextBlock Height="24" Margin="70,2,0,0" TextWrapping="Wrap" Text="Job Completed!" Width="191" TextAlignment="Center" FontWeight="Bold" FontSize="18" HorizontalAlignment="Left"/>
        </StackPanel>
        <StackPanel Grid.Column="2" HorizontalAlignment="Center" Height="78" Grid.Row="2" VerticalAlignment="Center" Width="76">
            <Viewbox Grid.Column="1" HorizontalAlignment="center" Height="60" Margin="3,9,5,0" Grid.Row="3" Width="60" OpacityMask="#FFD91D1D" Panel.ZIndex="99">
                <Canvas xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml" Width="24" Height="24">
                    <Path Fill="Black" Data="M18.9,8.1L9,18L4.05,13.05L4.76,12.34L9,16.59L18.19,7.39L18.9,8.1Z" Panel.ZIndex="5" HorizontalAlignment="Center" VerticalAlignment="center" />
                </Canvas>
            </Viewbox>
        </StackPanel>
        <StackPanel HorizontalAlignment="Center" Height="85" Grid.Row="2" VerticalAlignment="Center" Width="204" Grid.Column="1">
            <TextBlock TextWrapping="Wrap" Height="73" Margin="20,4,5,0" Foreground="Black" HorizontalAlignment="Left" Text="Your job, or jobs, have all completed.  Please check the log for any messages to check that all went well." Width="173" TextAlignment="Center"/>
        </StackPanel>
        <StackPanel HorizontalAlignment="Left" Height="52" Grid.Row="3" Grid.ColumnSpan="2" VerticalAlignment="Center" Width="108" Margin="50,0,0,0" RenderTransformOrigin="0.5,0.5"/>
        <StackPanel HorizontalAlignment="Center" Height="52" Grid.Row="3" VerticalAlignment="Center" Width="204" RenderTransformOrigin="0.5,0.5" Grid.Column="1">
            <Button x:Name="jobdoneshowfolder" Content="View output folder" Height="31" Width="116" Margin="0,0,0,0" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'
$popup9 ='<Window x:Class="MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:Popup"
        mc:Ignorable="d"
        Title="popupattachment" Height="380" Width="486">
    <Grid Background="#FFE9F37B">
        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="259*"/>
            <ColumnDefinition Width="250*"/>
        </Grid.ColumnDefinitions>
        <Grid.RowDefinitions>
            <RowDefinition Height="18"/>
            <RowDefinition Height="34"/>
            <RowDefinition Height="297.013"/>
            <RowDefinition Height="0*"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="32" Margin="103,0,0,0" Grid.Row="1" VerticalAlignment="Center" Width="289">
            <TextBlock Height="24" TextWrapping="Wrap" Text="Attachments" Width="283" TextAlignment="Center" FontWeight="Bold" FontSize="18"/>
        </StackPanel>
        <StackPanel Grid.ColumnSpan="2" HorizontalAlignment="Left" Height="305" Margin="57,0,0,0" Grid.Row="2" VerticalAlignment="Center" Width="377">
            <TextBlock TextWrapping="Wrap" Height="272" Foreground="Black" HorizontalAlignment="Left"><Run FontSize="12.666666666666666" Text="Here you have one simple option:"/><LineBreak/><Run FontSize="12.666666666666666"/><LineBreak/><Run FontSize="12.666666666666666" Text="1. Where you can select a folder of PDF files which you wish to insert into another PDF as attachments. This allows the reader of this PDF to ensure they have access to embedded files."/><LineBreak/><LineBreak/><Run Text="When creating PDF files (either ''Save As'' or ''Print To'') then any files that have been embedded as objects will not be accessible to the reader."/><LineBreak/><Run/><LineBreak/><Run Text="By adding these embedded files as attachments, you can ensure that the reader has access to these files."/><LineBreak/><Run/><LineBreak/><Run FontSize="12.666666666666666" Text="Good luck!"/></TextBlock>
            <Button Name="ClosePopup_attachment" Content="Close" Height="27" Width="118" Background="#FFBEBEBE"/>
        </StackPanel>
    </Grid>
</Window>'


function SetPopup {
  param(
    [parameter(Mandatory=$true)] [string]$popupfile,
    [Switch]$IsModal
  )

    $PopupDetails = @{
        xaml = $popupfile
        Title = $null
        Width = $null
        Height = $null
    }
    $found = $popupfile -match "Title.*"
    if($found) { 
        $system = ($matches[0].replace('"',"")).replace(">","")
        $i = 0
        foreach ($keyOrValue in $system -split '[= ]') {
            if ($i++ % 2 -eq 0) { 
                $varName = $keyOrValue
            } else { 
                $PopupDetails.$varname = $keyOrValue.trim()
            }
        }
        $popupgrid = ($PopupDetails.xaml -split $PopupDetails.width + '">').replace("</Window>","")
        If($IsModal) {
            $popupstart = '<Popup Name="' + $PopupDetails.title + '" Placement="Center" StaysOpen="true" AllowsTransparency="True" PopupAnimation="Fade" OpacityMask="#FFC86E6E" IsOpen="False" Width="' + $PopupDetails.width + '" Height="' + $PopupDetails.height + '">'
        } else {
            $popupstart = '<Popup Name="' + $PopupDetails.title + '" Placement="Center" StaysOpen="false" AllowsTransparency="True" PopupAnimation="Fade" OpacityMask="#FFC86E6E" IsOpen="False" Width="' + $PopupDetails.width + '" Height="' + $PopupDetails.height + '">'
        }
        $popupfinal = $popupstart + $popupgrid[1] + "</Popup>"
        return $popupfinal
     }
     return $false
}

$Allpopups  = SetPopup $popup1
$Allpopups += SetPopup $popup2
$Allpopups += SetPopup $popup3
$Allpopups += SetPopup $popup4
$Allpopups += SetPopup $popup5
$Allpopups += SetPopup $popup6
$Allpopups += SetPopup $popup7 -IsModal
$Allpopups += SetPopup $popup8 -IsModal
$Allpopups += SetPopup $popup9

# Not working dont use
<#
        Opacity="0" AllowsTransparency="True" WindowStyle="None">
    <Window.Triggers>
        <EventTrigger RoutedEvent="Window.Loaded">
            <BeginStoryboard>
                <Storyboard x:Key="FadeIn" Storyboard.TargetProperty="Opacity">
                    <DoubleAnimation Storyboard.TargetName="PDF_Tool" Duration="0:0:1" From="0" To="1"/>
                </Storyboard>
            </BeginStoryboard>
        </EventTrigger>
    </Window.Triggers>
#>

# Main Form XAML - 
$inputXML = @"
<Window x:Name="PDF_Tool" x:Class="PDFTOOL.MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:d="http://schemas.microsoft.com/expression/blend/2008"
        xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
        xmlns:local="clr-namespace:PDFTOOL"
        mc:Ignorable="d"
        Title="PDF Tool" Height="635" Width="1000" ResizeMode="CanMinimize" WindowStartupLocation="CenterScreen">
    <Grid x:Name="topgrid"  Background="DarkBlue">
        <Grid Margin="606,0,53,549" Panel.ZIndex="99">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="0*"/>
                <ColumnDefinition Width="336"/>
                <ColumnDefinition Width="0*"/>
            </Grid.ColumnDefinitions>
            <Grid.RowDefinitions>
                <RowDefinition Height="22"/>
            </Grid.RowDefinitions>
            <StackPanel Grid.Column="1" Grid.Row="0" VerticalAlignment="Top" Height="20" Panel.ZIndex="0" Margin="0,3,-36,0" Grid.ColumnSpan="3">
                <TextBlock x:Name="helpfeedback_Bar" HorizontalAlignment="Left" Margin="0,0,0,0" Foreground="White" TextWrapping="Wrap" FontSize="13" Width="330" TextAlignment="left" Height="29">Click here to provide bug and feature request:
                <Hyperlink NavigateUri="https://forms.microsoft.com/e/EcjWGYu3MV">                
                <Hyperlink.Style>
                    <Style TargetType="Hyperlink" BasedOn="{StaticResource {x:Type Hyperlink}}">
                        <Setter Property="Foreground" Value="Yellow"/>
                       <Style.Triggers>
                          <Trigger Property="Hyperlink.IsMouseOver" Value="True">
                            <Setter Property="Foreground" Value="LightGreen"/>
                          </Trigger>
                       </Style.Triggers>
                    </Style>
                </Hyperlink.Style><Run Text="Feedback"/></Hyperlink></TextBlock>
            </StackPanel>
        </Grid>
        <TabControl x:Name="maintabs">
            <TabItem Header="Settings" Margin="0,0,0,0" Height="NaN">
                <Grid x:Name="settingsgrid" Background="#FF9FCAEA">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition/>
                    </Grid.ColumnDefinitions>
                    <TextBox x:Name="qpdf_path" HorizontalAlignment="Left" Margin="234,173,0,0" VerticalAlignment="Top" Width="553" Height="18"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,16,0,0" TextWrapping="Wrap" Text="Professionals Dont Fail - Toolbox (PDF)" VerticalAlignment="Top" Width="316" FontWeight="Bold" FontSize="16" Height="21"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Basic Settings" VerticalAlignment="Top" Width="158" FontWeight="Bold" FontSize="14" Height="19"/>
                    <TextBlock HorizontalAlignment="Left" Margin="51,73,0,0" TextWrapping="Wrap" Text="You can set some basic settings here.  If the source and target folders are not set, then the default directory for both file selection and processed output will be defaulted to the user Documents folder. " VerticalAlignment="Top" Width="762" Height="31"/>
                    <Button x:Name="qpdfselect" Content="Find QPDF" HorizontalAlignment="Left" Margin="51,173,0,0" VerticalAlignment="Top" Width="92" Height="19"/>
                    <TextBox x:Name="source_path" HorizontalAlignment="Left" Margin="234,243,0,0" VerticalAlignment="Top" Width="553" Height="18"/>
                    <Button x:Name="sourceselect" Content="Browse folders" HorizontalAlignment="Left" Margin="51,243,0,0" VerticalAlignment="Top" Width="92" Height="19"/>
                    <TextBox x:Name="output_path" HorizontalAlignment="Left" Margin="234,0,0,0" VerticalAlignment="Center" Width="553" Height="18"/>
                    <Button x:Name="outputselect" Content="Browse folders" HorizontalAlignment="Left" Margin="51,0,0,0" VerticalAlignment="Center" Width="92" Height="19"/>
                    <TextBlock HorizontalAlignment="Left" Margin="51,119,0,0" TextWrapping="Wrap" Text="For individual tab field settings, if they are checked or have values in they will be executed when you submit the task,." VerticalAlignment="Top" Width="762" Height="16"/>
                    <TextBlock HorizontalAlignment="Left" Margin="157,173,0,0" TextWrapping="Wrap" Text="QPDF Folder:" VerticalAlignment="Top" Height="16" Width="69"/>
                    <TextBlock HorizontalAlignment="Left" Margin="157,244,0,0" TextWrapping="Wrap" Text="Source Files:" VerticalAlignment="Top" Height="16" Width="65"/>
                    <TextBlock HorizontalAlignment="Left" Margin="157,0,0,0" TextWrapping="Wrap" Text="Output Files:" VerticalAlignment="Center" Height="16" Width="67"/>
                    <TextBlock HorizontalAlignment="Left" Margin="51,210,0,0" TextWrapping="Wrap" Text="Default Folders" VerticalAlignment="Top" Width="108" FontWeight="Bold" Height="16"/>
                    <TextBlock HorizontalAlignment="Left" Margin="51,333,0,0" TextWrapping="Wrap" Text="NB: If the Output folder selection is blank, then default output will go to your OneDrive Documents folder." VerticalAlignment="Top" Width="762" FontWeight="Bold" Height="16"/>
                    <TextBlock x:Name="qpdfpathwarning" HorizontalAlignment="Left" Margin="450,156,0,0" TextWrapping="Wrap" Text="Please note: This directory does not exist! Please re-select." VerticalAlignment="Top" Width="337" Foreground="Red" FontWeight="Bold" Visibility="visible" Height="16"/>
                    <TextBlock x:Name="sourcepathwarning" HorizontalAlignment="Left" Margin="450,225,0,0" TextWrapping="Wrap" Text="Please note: This directory does not exist! Please re-select." VerticalAlignment="Top" Width="337" Foreground="Red" FontWeight="Bold" Visibility="visible" Height="16"/>
                    <TextBlock x:Name="outputpathwarning" HorizontalAlignment="Left" Margin="450,266,0,0" TextWrapping="Wrap" Text="Please note: This directory does not exist! Please re-select." VerticalAlignment="Top" Width="337" Foreground="Red" FontWeight="Bold" Visibility="visible" Height="16"/>
                    <Button x:Name="HelpPopupSettings" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                    <Label Content="Options:" HorizontalAlignment="Left" Margin="48,372,0,0" VerticalAlignment="Top" Width="92" FontWeight="Bold"/>
                    <CheckBox x:Name="OGVFileSelection" Content="Use alternative grid view file selection.  This lists all PDF files within the Source folder structure and provides filtering options to select files." HorizontalAlignment="Left" Margin="105,422,0,0" VerticalAlignment="Top" Tag="fileselectionoption"/>
                    <TextBlock HorizontalAlignment="Left" Margin="53,398,0,0" TextWrapping="Wrap" Text="By default, you will use the standard file selection window. This requires you to navigate the folder structure in the Source folder to find the right PDF file." VerticalAlignment="Top"/>
                    <Label Content="OR - " HorizontalAlignment="Left" Margin="68,416,0,0" VerticalAlignment="Top"/>
                    <TextBlock HorizontalAlignment="Left" Margin="53,447,0,0" TextWrapping="Wrap" Text="Opt for a simpler interface.  We will hide some of the more detailed choices making the interface simpler to use. [NB: Currently only partially implemented]" VerticalAlignment="Top"/>
                    <CheckBox x:Name="HideChoices" Content="Hide some options and simplify the choices." HorizontalAlignment="Left" Margin="105,474,0,0" VerticalAlignment="Top" Tag="fileselectionoption" IsChecked="True"/>
                    <CheckBox x:Name="RetainLastModifiedDate" Content="Retain original Last Modified date of all files after applying watermarks and page rotations?" HorizontalAlignment="Left" Margin="105,502,0,0" VerticalAlignment="Top" Tag="fileselectionoption" IsChecked="True"/>
                </Grid>
            </TabItem>

            <TabItem x:Name="InsertTabDetailed" Header="Insert &amp; Extract" Margin="0,0,0,0" Visibility="Visible">
                <Grid x:Name="insertextractgrid1" Background="#FF9FCAEA" Visibility="Visible">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition/>
                    </Grid.ColumnDefinitions>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Extract, Remove and Insert" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="16" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="921" Height="35" Text="Here you can EXTRACT specific pages or page ranges from a PDF file either individually or as a single file.  You can create a copy of the original file with those pages removed.  You can also INSERT pages from a second file into the first fle. After inserting those pages into file 1, you can also choose to copy file 2 with the inserted pages removed."/>
                    <StackPanel>
                        <Grid x:Name="insertextractgrid">
                            <RadioButton x:Name="ExtractCopy_Extract" Content="Extract pages from file 1" HorizontalAlignment="Left" Margin="49,144,0,0" VerticalAlignment="Top" GroupName="insertaction" FontWeight="Bold" IsChecked="False"/>
                            <RadioButton x:Name="ExtractCopy_Copy" Content="Add pages from file 2 to file 1" HorizontalAlignment="Left" Margin="49,354,0,0" VerticalAlignment="Top" GroupName="insertaction" FontWeight="Bold" Tag="simple_mu_-50_U"/>
                            <Button x:Name="Insertselectfile1" Content="Select File" HorizontalAlignment="Left" Margin="92,191,0,0" VerticalAlignment="Top" Width="66" IsEnabled="False" Tag="inserttag3"/>
                            <TextBlock HorizontalAlignment="Left" Margin="92,168,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                            <TextBlock HorizontalAlignment="Left" Margin="169,168,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top"/>
                            <TextBlock x:Name="insert_sourcefile1Size" HorizontalAlignment="Left" Margin="244,168,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="21" Tag=""/>
                            <Button x:Name="RemoveInsertFile1" Content="X" HorizontalAlignment="Left" Margin="163,191,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" IsEnabled="False" Tag="inserttag3"/>
                            <TextBlock HorizontalAlignment="Left" Margin="53,193,0,0" TextWrapping="Wrap" Text="File 01" VerticalAlignment="Top"/>
                            <TextBox x:Name="insert_sourcefile1" HorizontalAlignment="Left" Margin="188,192,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="684" IsEnabled="False" ClipToBounds="True" Tag="inserttag3"/>
                            <Button x:Name="view_insert_sourcefile1" Content="View File" HorizontalAlignment="Left" Margin="881,191,0,0" VerticalAlignment="Top" Width="68" IsEnabled="False" Tag="inserttag3"/>
                            <TextBlock x:Name="PageListBlock" HorizontalAlignment="Left" Margin="92,293,0,0" TextWrapping="Wrap" Text="Page list and/or range: List individual page numbers or ranges. Separate each using a comma.  Click the Help button (?) for information on how to specify pages. Both ''z'' and ''r'' options are supported." VerticalAlignment="Top" Width="767" Tag="simple_mu_-28_U"/>
                            <RadioButton x:Name="RemoveLeave_Leave" Content="Do nothing to the source file" HorizontalAlignment="Left" Margin="569,271,0,0" VerticalAlignment="Top" Width="197" GroupName="extractaction" Panel.ZIndex="22" IsChecked="True" IsEnabled="False" Tag="inserttag4_complex"/>
                            <RadioButton x:Name="RemoveLeave_Remove" Content="Copy source file with the selected pages removed." HorizontalAlignment="Left" Margin="569,253,0,0" VerticalAlignment="Top" Width="295" GroupName="extractaction" Height="21" IsEnabled="False" Tag="inserttag4_complex"/>
                            <CheckBox x:Name="SinglePages" Content="Separate each extracted page" HorizontalAlignment="Left" Margin="568,234,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="inserttag4"/>
                            <TextBlock HorizontalAlignment="Left" Margin="610,213,0,0" TextWrapping="Wrap" Text=" When extracting the pages, then: " VerticalAlignment="Top" Width="192" Background="#FF9FCAEA" FontWeight="Bold" Tag=""/>
                            <Button x:Name="InsertSelectfile2" Content="Select File" HorizontalAlignment="Left" Margin="92,395,0,0" VerticalAlignment="Top" Width="66" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U"/>
                            <TextBlock x:Name="filedetailstext" HorizontalAlignment="Left" Margin="92,372,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold" Tag="simple_mu_-50_U"/>
                            <TextBlock x:Name="NoPagesTxt" HorizontalAlignment="Left" Margin="163,372,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Tag="simple_mu_-50_U"/>
                            <TextBlock x:Name="insert_sourcefile2Size" HorizontalAlignment="Left" Margin="238,372,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="21" Tag="simple_mu_-50_U"/>
                            <Button x:Name="RemoveInsertFile2" Content="X" HorizontalAlignment="Left" Margin="163,395,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U"/>
                            <TextBlock x:Name="File02txt" HorizontalAlignment="Left" Margin="53,397,0,0" TextWrapping="Wrap" Text="File 02" VerticalAlignment="Top" Tag="simple_mu_-50_U"/>
                            <TextBox x:Name="insert_sourcefile2" HorizontalAlignment="Left" Margin="188,396,0,0" VerticalAlignment="Top" Width="684" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U"/>
                            <Button x:Name="View_insert_sourcefile2" Content="View File" HorizontalAlignment="Left" Margin="881,395,0,0" VerticalAlignment="Top" Width="68" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U"/>
                            <TextBox x:Name="File1PageSelection" HorizontalAlignment="Left" Margin="92,232,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="263" IsEnabled="False" Tag="inserttag4"/>
                            <TextBlock HorizontalAlignment="Left" Margin="187,215,0,0" TextWrapping="Wrap" Text="Numbers must not exceed:" VerticalAlignment="Top" Width="144"/>
                            <TextBlock x:Name="maxnumbersextract" HorizontalAlignment="Left" Margin="334,215,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="29"/>
                            <TextBlock HorizontalAlignment="Left" Margin="94,214,0,0" TextWrapping="Wrap" Text="Page range(s):" VerticalAlignment="Top" Width="79"/>
                            <Button x:Name="ShowPageHelp" Content="?" HorizontalAlignment="Left" Margin="433,232,0,0" VerticalAlignment="Top" Width="20" Tag="inserttag4"/>
                            <CheckBox x:Name="ExtractAsTyped" Content="Use as-is" HorizontalAlignment="Left" Margin="457,235,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="inserttag4_complex"/>
                            <TextBox x:Name="ExtractedFileName" HorizontalAlignment="Left" Margin="92,271,0,0" VerticalAlignment="Top" Width="422" IsEnabled="False" Tag="inserttag3_complex"/>
                            <TextBlock HorizontalAlignment="Left" Margin="94,253,0,0" TextWrapping="Wrap" Text="Output filename:" VerticalAlignment="Top" Width="97" Tag="complex"/>
                            <TextBox x:Name="File2PageSelection" HorizontalAlignment="Left" Margin="92,439,0,0" VerticalAlignment="Top" Width="263" IsEnabled="False" Tag="inserttag1_complex"/>
                            <TextBlock HorizontalAlignment="Left" Margin="187,420,0,0" TextWrapping="Wrap" Text="Numbers must not exceed:" VerticalAlignment="Top" Width="150" Tag="complex"/>
                            <TextBlock x:Name="maxnumberscopy" HorizontalAlignment="Left" Margin="343,420,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="21" Tag="complex"/>
                            <Button x:Name="ShowPageHelp1" Content="?" HorizontalAlignment="Left" Margin="433,439,0,0" VerticalAlignment="Top" Width="20" Tag="inserttag1_complex"/>
                            <CheckBox x:Name="CopyAsTyped" Content="Use as-is" HorizontalAlignment="Left" Margin="457,442,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="inserttag1_complex"/>
                            <TextBlock HorizontalAlignment="Left" Margin="92,460,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="445" Text="Pages separated with commas (i.e., 1,2,5).  If left blank, all pages will be selected." Tag="complex"/>
                            <RadioButton x:Name="AfterCopy_Leave" Content="Do nothing" HorizontalAlignment="Left" Margin="562,485,0,0" VerticalAlignment="Top" Width="85" GroupName="copyaction" IsChecked="True" IsEnabled="False" Tag="inserttag1_complex"/>
                            <RadioButton x:Name="AfterCopy_Remove" Content="Copy it with selected pages removed" HorizontalAlignment="Left" Margin="648,485,0,0" VerticalAlignment="Top" Width="216" GroupName="copyaction" Height="21" IsEnabled="False" Tag="inserttag1_complex"/>
                            <RadioButton x:Name="insertlocation_start" Content="Start" HorizontalAlignment="Left" Margin="556,440,0,0" VerticalAlignment="Top" Width="51" GroupName="pageaction" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U_simple_ml_-359_L"/>
                            <RadioButton x:Name="insertlocation_before" Content="before or" HorizontalAlignment="Left" Margin="642,440,0,0" VerticalAlignment="Top" Width="71" GroupName="pageaction" IsEnabled="False" Tag="inserttag1_complex"/>
                            <RadioButton x:Name="insertlocation_end" Content="End" HorizontalAlignment="Left" Margin="601,440,0,0" VerticalAlignment="Top" Width="41" GroupName="pageaction" RenderTransformOrigin="0.5,0.5" IsChecked="True" IsEnabled="False" Tag="inserttag1_simple_mu_-50_U_simple_ml_-349_L"/>
                            <RadioButton x:Name="insertlocation_after" Content="after this page:" HorizontalAlignment="Left" Margin="712,440,0,0" VerticalAlignment="Top" Width="99" GroupName="pageaction" IsEnabled="False" Tag="inserttag1_complex" />
                            <TextBox x:Name="File1PageNo" HorizontalAlignment="Left" Margin="812,441,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="54" IsEnabled="False" Tag="inserttag1_complex"/>
                            <TextBlock HorizontalAlignment="Left" Margin="566,468,0,0" TextWrapping="Wrap" Text="After copying the pages, then with file 2:" VerticalAlignment="Top" Width="236" Background="#FF9FCAEA" FontWeight="Bold" Tag="complex"/>
                            <TextBlock x:Name="insert_pages" HorizontalAlignment="Left" Margin="564,415,0,0" TextWrapping="Wrap" Text="Insert pages in File 1 at the:" VerticalAlignment="Top" Width="164" Background="#FF9FCAEA" FontWeight="Bold" Tag="simple_mu_-50_U_simple_ml_-359_L" />
                            <TextBlock HorizontalAlignment="Left" Margin="786,424,0,0" TextWrapping="Wrap" Text="Max no:" VerticalAlignment="Top" Tag="complex" />
                            <TextBlock x:Name="maxnumberscopyto" HorizontalAlignment="Left" Margin="833,424,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="30" IsEnabled="False" Tag="complex"/>
                            <Button x:Name="InsertGoFile1" Content="GO" HorizontalAlignment="Left" Margin="882,222,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16" IsEnabled="False" Tag="inserttag4"/>
                            <TextBlock HorizontalAlignment="Left" Margin="885,289,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center"/>
                            <TextBlock x:Name="jobnumber1" HorizontalAlignment="Left" Margin="885,303,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White"/>
                            <TextBlock HorizontalAlignment="Left" Margin="92,419,0,0" TextWrapping="Wrap" Text="Page range(s):" VerticalAlignment="Top" Width="81" Tag="complex"/>
                            <TextBlock HorizontalAlignment="Left" Margin="515,274,0,0" TextWrapping="Wrap" Text=".PDF" VerticalAlignment="Top" Width="33" Tag="complex"/>
                            <Button x:Name="InsertGoFile2" Content="GO" HorizontalAlignment="Left" Margin="882,421,0,0" VerticalAlignment="Top" Width="66" Height="66" FontWeight="Bold" FontSize="16" IsEnabled="False" Tag="inserttag1__simple_mu_-50_U"/>
                            <TextBlock HorizontalAlignment="Left" Margin="884,488,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="62" TextAlignment="Center" Tag="simple_mu_-50_U"/>
                            <TextBlock x:Name="jobnumber2" HorizontalAlignment="Left" Margin="885,503,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="62" TextAlignment="Center" Foreground="White" Tag="simple_mu_-50_U"/>
                            <TextBlock x:Name="file1pathwarning" HorizontalAlignment="Left" Margin="570,174,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                            <TextBlock x:Name="file2pathwarning" HorizontalAlignment="Left" Margin="569,376,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                            <Rectangle HorizontalAlignment="Left" Height="30" Margin="549,477,0,0" Stroke="white" VerticalAlignment="Top" Width="322" RenderTransformOrigin="0.5,0.5" Panel.ZIndex="-1" Tag="complex"/>
                            <Rectangle x:Name="ExtractWhiteBox" HorizontalAlignment="Left" Height="69" Margin="551,222,0,0" Stroke="white" VerticalAlignment="Top" Width="308" RenderTransformOrigin="0.5,0.5" Panel.ZIndex="-1" Tag="simple_rh_-39_H"/>
                            <Rectangle x:Name="midwhitelinebox" HorizontalAlignment="Left" Height="42" Margin="549,423,0,0" Stroke="white" VerticalAlignment="Top" Width="322" RenderTransformOrigin="0.5,0.5" Panel.ZIndex="-1" Tag="simple_mu_-50_U_simple_ml_-359_L_simple_sw_-130_W"/>
                            <Rectangle x:Name="insertextract_whitebox" HorizontalAlignment="Center" Margin="0,123,0,-8" Stroke="white" Width="932" RenderTransformOrigin="0.5,0.5" Panel.ZIndex="-2" Tag="simple_rh_-30_H"/>
                            <TextBlock HorizontalAlignment="Left" Margin="60,114,0,0" TextWrapping="Wrap" Text="Select an action:" VerticalAlignment="Top" Width="89" Background="#FF9FCAEA"/>
                            <CheckBox x:Name="ExtractAsTyped_AllPages" Content="All pages" HorizontalAlignment="Left" Margin="359,234,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="inserttag4"/>
                            <CheckBox x:Name="CopyAsTyped_AllPages" Content="All pages" HorizontalAlignment="Left" Margin="359,441,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="inserttag1_complex"/>
                        </Grid>
                    </StackPanel>
                    <Button x:Name="HelpPopupInsert" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                </Grid>
            </TabItem>
            <TabItem Header="Merge" Margin="0,0,0,0">
                <Grid x:Name="mergegrid" Background="#FF9FCAEA">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition/>
                    </Grid.ColumnDefinitions>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Merge Files" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="20" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="955" Height="53" Foreground="Black"><Run Text="Here you can merge two or more PDF documents into a single PDF file.  Select the files you wish to merge.  Then indicate which order you wish the files to be merged by selecting the order number.  You may also merge folder(s) of files in a particular order. The 5 choice merge output filename will use the name of the first file to be merged with a suffix '-merged'.  NB"/><Run Text=": "/><Run Text="Output name for folder merges will be as follows: &quot;"/><Run Text="MultifileMerge-&lt;job number&gt;-with-&lt;total files merged&gt;-files-merged.pdf"/><Run Text="&quot;"/></TextBlock>
                    <Button x:Name="selectmergefile1" Content="Select File" HorizontalAlignment="Left" Margin="53,169,0,0" VerticalAlignment="Top" Width="66" Tag="mergetag1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,152,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,152,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top"/>
                    <TextBlock x:Name="mergefile1size" HorizontalAlignment="Left" Margin="297,152,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="31" RenderTransformOrigin="0.476,0.444"/>
                    <Button x:Name="Removemergefile1" Content="X" HorizontalAlignment="Left" Margin="124,169,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="mergetag1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,170,0,0" TextWrapping="Wrap" Text="File 01" VerticalAlignment="Top"/>
                    <TextBox x:Name="mergefile1" HorizontalAlignment="Left" Margin="148,170,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="mergetag1"/>
                    <TextBlock x:Name="merge1pathwarning" HorizontalAlignment="Left" Margin="414,153,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <Button x:Name="view_mergefile1" Content="View File" HorizontalAlignment="Left" Margin="718,169,0,0" VerticalAlignment="Top" Width="58" Tag="mergetag1"/>
                    <RadioButton x:Name="RB11" Content="" HorizontalAlignment="Left" Margin="784,173,0,0" VerticalAlignment="Top" GroupName="groupbox5" Width="15"/>
                    <Button x:Name="selectmergefile2" Content="Select File" HorizontalAlignment="Left" Margin="53,209,0,0" VerticalAlignment="Top" Width="66" Tag="mergetag1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,192,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,192,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top"/>
                    <TextBlock x:Name="mergefile2size" HorizontalAlignment="Left" Margin="297,192,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="31"/>
                    <Button x:Name="Removemergefile2" Content="X" HorizontalAlignment="Left" Margin="124,209,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="mergetag1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,210,0,0" TextWrapping="Wrap" Text="File 02" VerticalAlignment="Top"/>
                    <TextBox x:Name="mergefile2" HorizontalAlignment="Left" Margin="148,210,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="mergetag1"/>
                    <TextBlock x:Name="merge2pathwarning" HorizontalAlignment="Left" Margin="414,193,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <Button x:Name="view_mergefile2" Content="View File" HorizontalAlignment="Left" Margin="718,209,0,0" VerticalAlignment="Top" Width="58" Tag="mergetag1"/>
                    <RadioButton x:Name="RB12" Content="" HorizontalAlignment="Left" Margin="784,213,0,0" VerticalAlignment="Top" GroupName="groupbox5" Width="15"/>
                    <Button x:Name="selectmergefile3" Content="Select File" HorizontalAlignment="Left" Margin="53,252,0,0" VerticalAlignment="Top" Width="66" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,234,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,234,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Tag="complex"/>
                    <TextBlock x:Name="mergefile3size" HorizontalAlignment="Left" Margin="297,234,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="31" Tag="complex"/>
                    <Button x:Name="Removemergefile3" Content="X" HorizontalAlignment="Left" Margin="124,252,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,252,0,0" TextWrapping="Wrap" Text="File 03" VerticalAlignment="Top" Tag="complex"/>
                    <TextBox x:Name="mergefile3" HorizontalAlignment="Left" Margin="148,252,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="mergetag1_complex"/>
                    <TextBlock x:Name="merge3pathwarning" HorizontalAlignment="Left" Margin="414,235,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible" Tag=""/>
                    <Button x:Name="view_mergefile3" Content="View File" HorizontalAlignment="Left" Margin="718,250,0,0" VerticalAlignment="Top" Width="58" Tag="mergetag1_complex"/>
                    <RadioButton x:Name="RB13" Content="" HorizontalAlignment="Left" Margin="784,254,0,0" VerticalAlignment="Top" GroupName="groupbox5" Width="15" Tag="complex"/>
                    <Button x:Name="selectmergefile4" Content="Select File" HorizontalAlignment="Left" Margin="53,292,0,0" VerticalAlignment="Top" Width="66" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,275,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,275,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Tag="complex"/>
                    <TextBlock x:Name="mergefile4size" HorizontalAlignment="Left" Margin="297,275,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="31" Tag="complex"/>
                    <Button x:Name="Removemergefile4" Content="X" HorizontalAlignment="Left" Margin="124,292,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,293,0,0" TextWrapping="Wrap" Text="File 04" VerticalAlignment="Top" Tag="complex"/>
                    <TextBox x:Name="mergefile4" HorizontalAlignment="Left" Margin="148,293,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="mergetag1_complex"/>
                    <TextBlock x:Name="merge4pathwarning" HorizontalAlignment="Left" Margin="414,276,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible" Tag=""/>
                    <Button x:Name="view_mergefile4" Content="View File" HorizontalAlignment="Left" Margin="718,292,0,0" VerticalAlignment="Top" Width="58" Tag="mergetag1_complex"/>
                    <RadioButton x:Name="RB14" Content="" HorizontalAlignment="Left" Margin="784,296,0,0" VerticalAlignment="Top" GroupName="groupbox5" Width="15" Tag="complex"/>
                    <Button x:Name="selectmergefile5" Content="Select File" HorizontalAlignment="Left" Margin="53,333,0,0" VerticalAlignment="Top" Width="66" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,316,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,316,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Tag="complex"/>
                    <TextBlock x:Name="mergefile5size" HorizontalAlignment="Left" Margin="297,316,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="31" Tag="complex"/>
                    <Button x:Name="Removemergefile5" Content="X" HorizontalAlignment="Left" Margin="124,333,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="mergetag1_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,334,0,0" TextWrapping="Wrap" Text="File 05" VerticalAlignment="Top" Tag="complex"/>
                    <TextBox x:Name="mergefile5" HorizontalAlignment="Left" Margin="148,334,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="mergetag1_complex"/>
                    <TextBlock x:Name="merge5pathwarning" HorizontalAlignment="Left" Margin="414,317,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible" Tag=""/>
                    <Button x:Name="view_mergefile5" Content="View File" HorizontalAlignment="Left" Margin="718,333,0,0" VerticalAlignment="Top" Width="58" Tag="mergetag1_complex"/>
                    <RadioButton x:Name="RB15" Content="" HorizontalAlignment="Left" Margin="784,337,0,0" VerticalAlignment="Top" GroupName="groupbox5" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB21" Content="" HorizontalAlignment="Left" Margin="804,173,0,0" VerticalAlignment="Top" GroupName="groupbox6" Panel.ZIndex="5" Width="15"/>
                    <RadioButton x:Name="RB22" Content="" HorizontalAlignment="Left" Margin="804,213,0,0" VerticalAlignment="Top" GroupName="groupbox6" Panel.ZIndex="5" Width="15"/>
                    <RadioButton x:Name="RB23" Content="" HorizontalAlignment="Left" Margin="804,254,0,0" VerticalAlignment="Top" GroupName="groupbox6" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB24" Content="" HorizontalAlignment="Left" Margin="804,296,0,0" VerticalAlignment="Top" GroupName="groupbox6" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB25" Content="" HorizontalAlignment="Left" Margin="804,337,0,0" VerticalAlignment="Top" GroupName="groupbox6" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB31" Content="" HorizontalAlignment="Left" Margin="824,173,0,0" VerticalAlignment="Top" GroupName="groupbox7" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB32" Content="" HorizontalAlignment="Left" Margin="824,213,0,0" VerticalAlignment="Top" GroupName="groupbox7" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB33" Content="" HorizontalAlignment="Left" Margin="824,254,0,0" VerticalAlignment="Top" GroupName="groupbox7" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB34" Content="" HorizontalAlignment="Left" Margin="824,296,0,0" VerticalAlignment="Top" GroupName="groupbox7" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB35" Content="" HorizontalAlignment="Left" Margin="824,337,0,0" VerticalAlignment="Top" GroupName="groupbox7" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB41" Content="" HorizontalAlignment="Left" Margin="844,173,0,0" VerticalAlignment="Top" GroupName="groupbox8" Panel.ZIndex="5" Cursor="" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB42" Content="" HorizontalAlignment="Left" Margin="844,213,0,0" VerticalAlignment="Top" GroupName="groupbox8" Panel.ZIndex="5" Cursor="" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB43" Content="" HorizontalAlignment="Left" Margin="844,254,0,0" VerticalAlignment="Top" GroupName="groupbox8" Panel.ZIndex="5" Cursor="" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB44" Content="" HorizontalAlignment="Left" Margin="844,296,0,0" VerticalAlignment="Top" GroupName="groupbox8" Panel.ZIndex="5" Cursor="" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB45" Content="" HorizontalAlignment="Left" Margin="844,337,0,0" VerticalAlignment="Top" GroupName="groupbox8" Panel.ZIndex="5" Cursor="" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB51" Content="" HorizontalAlignment="Left" Margin="864,173,0,0" VerticalAlignment="Top" GroupName="groupbox9" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB52" Content="" HorizontalAlignment="Left" Margin="864,213,0,0" VerticalAlignment="Top" GroupName="groupbox9" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB53" Content="" HorizontalAlignment="Left" Margin="864,254,0,0" VerticalAlignment="Top" GroupName="groupbox9" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB54" Content="" HorizontalAlignment="Left" Margin="864,296,0,0" VerticalAlignment="Top" GroupName="groupbox9" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <RadioButton x:Name="RB55" Content="" HorizontalAlignment="Left" Margin="864,337,0,0" VerticalAlignment="Top" GroupName="groupbox9" Panel.ZIndex="5" Width="15" Tag="complex"/>
                    <Rectangle x:Name="mergebox1" HorizontalAlignment="Left" Height="207" Margin="782,156,0,0" Stroke="White" VerticalAlignment="Top" Width="18" Panel.ZIndex="-1" Tag="simple_rh_-121_H"/>
                    <Rectangle x:Name="mergebox2" HorizontalAlignment="Left" Height="207" Margin="802,156,0,0" Stroke="White" VerticalAlignment="Top" Width="18" Tag="simple_rh_-121_H"/>
                    <Rectangle HorizontalAlignment="Left" Height="207" Margin="822,156,0,0" Stroke="White" VerticalAlignment="Top" Width="18" Tag="complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="207" Margin="842,156,0,0" Stroke="White" VerticalAlignment="Top" Width="18" Tag="complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="207" Margin="862,156,0,0" Stroke="White" VerticalAlignment="Top" Width="18" Tag="complex"/>
                    <TextBlock x:Name="insert_sourcefile1Size_Copy5" HorizontalAlignment="Left" Margin="785,148,0,0" TextWrapping="Wrap" TextAlignment="Center" Text="1" VerticalAlignment="Top" Width="12" RenderTransformOrigin="0.476,0.444" Background="#FF9FCAEA"/>
                    <TextBlock x:Name="insert_sourcefile1Size_Copy6" HorizontalAlignment="Left" Margin="805,148,0,0" TextWrapping="Wrap" TextAlignment="Center" Text="2" VerticalAlignment="Top" Width="12" RenderTransformOrigin="0.476,0.444" Background="#FF9FCAEA"/>
                    <TextBlock x:Name="insert_sourcefile1Size_Copy7" HorizontalAlignment="Left" Margin="825,148,0,0" TextWrapping="Wrap" TextAlignment="Center" Text="3" VerticalAlignment="Top" Width="12" RenderTransformOrigin="0.476,0.444" Background="#FF9FCAEA" Tag="complex"/>
                    <TextBlock x:Name="insert_sourcefile1Size_Copy8" HorizontalAlignment="Left" Margin="845,148,0,0" TextWrapping="Wrap" TextAlignment="Center" Text="4" VerticalAlignment="Top" Width="12" RenderTransformOrigin="0.476,0.444" Background="#FF9FCAEA" Tag="complex"/>
                    <TextBlock x:Name="insert_sourcefile1Size_Copy9" HorizontalAlignment="Left" Margin="865,148,0,0" TextWrapping="Wrap" TextAlignment="Center" Text="5" VerticalAlignment="Top" Width="12" RenderTransformOrigin="0.476,0.444" Background="#FF9FCAEA" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="757,117,0,0" TextWrapping="Wrap" Text="Choose order in which they are merged." VerticalAlignment="Top" Width="150" TextAlignment="Center"/>
                    <Button x:Name="mergego" Content="GO" HorizontalAlignment="Left" Margin="902,218,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16" Tag="simple_mu_-50_U"/>
                    <TextBlock x:Name="jobrun3" HorizontalAlignment="Left" Margin="905,286,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center" Tag="simple_mu_-50_U"/>
                    <TextBlock x:Name="jobnumber3" HorizontalAlignment="Left" Margin="905,300,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White" Tag="simple_mu_-50_U"/>
                    <TextBlock x:Name="Orderwarning" HorizontalAlignment="Left" Height="30" Margin="783,368,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="98" TextAlignment="Center" FontSize="10" FontWeight="Bold" Foreground="#FFE21414" Tag="simple_mu_-121_U_simple_ml_-29_L"><Run Text="WARNING"/><LineBreak/><Run Text="Merge order clash!!"/></TextBlock>
                    <CheckBox x:Name="mergefolderfiles" Content="or select a folder to merge all files." HorizontalAlignment="Left" Margin="53,378,0,0" VerticalAlignment="Top" Tag="simple_mu_-121_U"/>
                    <Button x:Name="multimergefolderselect" Content="Source Folder" HorizontalAlignment="Left" Margin="52,399,0,0" VerticalAlignment="Top" Width="95" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <Button x:Name="removemultimergefolder" Content="X" HorizontalAlignment="Left" Margin="152,399,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <TextBox x:Name="multimergefolderpath" HorizontalAlignment="Left" Margin="176,400,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="540" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U" Height="19"/>
                    <CheckBox x:Name="mergeincludesubfolders" Content="Include sub-folders?" HorizontalAlignment="Left" Margin="738,402,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <TextBlock x:Name="multimergefilepathwarning" HorizontalAlignment="Left" Margin="398,383,0,0" TextWrapping="Wrap" Text="Please note: This folder does not exist! Please re-select." VerticalAlignment="Top" Width="324" Foreground="Red" FontWeight="Bold" Visibility="visible" Tag="simple_mu_-121_U"/>
                    <RadioButton x:Name="mergebydate" Content="By last modified date [new to old]" HorizontalAlignment="Left" Margin="524,427,0,0" VerticalAlignment="Top" GroupName="Groupbox17" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <Label Content="Merge Ordered by:" HorizontalAlignment="Left" Margin="54,420,0,0" VerticalAlignment="Top" Tag="simple_mu_-121_U"/>
                    <RadioButton x:Name="mergebyname" Content="By name across folders [A-Z]" HorizontalAlignment="Left" Margin="344,427,0,0" VerticalAlignment="Top" GroupName="Groupbox17" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <CheckBox x:Name="mergereverseorder" Content="reverse the selected order" HorizontalAlignment="Left" Margin="738,427,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U"/>
                    <RadioButton x:Name="mergebynamedefault" Content="By name within folders [A-Z]" HorizontalAlignment="Left" Margin="166,427,0,0" VerticalAlignment="Top" GroupName="Groupbox17" IsEnabled="False" Tag="mergetag2_simple_mu_-121_U" IsChecked="True"/>
                    <Button x:Name="HelpPopupMerge" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                </Grid>
            </TabItem>
            <TabItem Header="Rotate" Margin="0,0,0,0">
                <Grid x:Name="rotategrid" Background="#FF9FCAEA">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition Width="136*"/>
                        <ColumnDefinition Width="361*"/>
                    </Grid.ColumnDefinitions>
                    <Button x:Name="selectrotatefile" Content="Select File" HorizontalAlignment="Left" Margin="53,169,0,0" VerticalAlignment="Top" Width="66"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,152,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,152,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Grid.ColumnSpan="2"/>
                    <TextBlock x:Name="rotatefilesize" HorizontalAlignment="Left" Margin="25,152,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="33" RenderTransformOrigin="0.476,0.444" Grid.Column="1"/>
                    <Button x:Name="Removerotatefile" Content="X" HorizontalAlignment="Left" Margin="124,169,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20"/>
                    <TextBox x:Name="rotatefilepath" HorizontalAlignment="Left" Margin="148,170,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Grid.ColumnSpan="2"/>
                    <TextBlock x:Name="rotatepathwarning" HorizontalAlignment="Left" Margin="142,153,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible" Grid.Column="1"/>
                    <Button x:Name="view_rotatefilepath" Content="View File" HorizontalAlignment="Left" Margin="446,169,0,0" VerticalAlignment="Top" Width="68" Grid.Column="1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Rotate Pages" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="21" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="925" Height="39" Text="Here you can selectively rotate individual pages in a PDF file.  In this release, all selected pages are rotated the same selected degrees." Grid.ColumnSpan="2"/>
                    <TextBox x:Name="RotatePageSelection" HorizontalAlignment="Left" Margin="148,220,0,0" VerticalAlignment="Top" Width="312" Grid.ColumnSpan="2"/>
                    <TextBlock HorizontalAlignment="Left" Margin="151,201,0,0" TextWrapping="Wrap" Text="Numbers must not exceed:" VerticalAlignment="Top" Width="150" Grid.ColumnSpan="2"/>
                    <TextBlock x:Name="maximumnumbersrotate" HorizontalAlignment="Left" Margin="25,201,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="33" Grid.Column="1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="74,220,0,0" TextWrapping="Wrap" Text="Page ranges:" VerticalAlignment="Top" Width="68"/>
                    <Button x:Name="ShowPageHelp2" Content="?" HorizontalAlignment="Left" Margin="193,220,0,0" VerticalAlignment="Top" Width="20" Grid.Column="1"/>
                    <CheckBox x:Name="rotatedocument" Content="All pages" HorizontalAlignment="Left" Margin="150,245,0,0" VerticalAlignment="Top"/>
                    <ComboBox x:Name="rotatevalue" HorizontalAlignment="Left" Margin="253,219,0,0" VerticalAlignment="Top" Width="120" BorderBrush="#FF897F7F" Grid.Column="1">
                        <ComboBox.Background>
                            <LinearGradientBrush EndPoint="0,1">
                                <GradientStop Color="#FFF0F0F0"/>
                                <GradientStop Color="White" Offset="1"/>
                            </LinearGradientBrush>
                        </ComboBox.Background>
                        <ComboBoxItem Content="90"/>
                        <ComboBoxItem Content="180"/>
                        <ComboBoxItem Content="270"/>
                    </ComboBox>
                    <TextBlock HorizontalAlignment="Left" Margin="225,201,0,0" TextWrapping="Wrap" Text="NB: Rotation is always clockwise." VerticalAlignment="Top" Width="179" Grid.Column="1"/>
                    <Button x:Name="rotatego" Content="GO" HorizontalAlignment="Left" Margin="547,170,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16" Grid.Column="1"/>
                    <TextBlock HorizontalAlignment="Left" Margin="550,237,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center" Grid.Column="1"/>
                    <TextBlock x:Name="jobnumber4" HorizontalAlignment="Left" Margin="550,253,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White" Grid.Column="1"/>
                    <Button x:Name="HelpPopupRotate" Content="Help" HorizontalAlignment="Left" Margin="670,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747" Grid.Column="1"/>
                </Grid>
            </TabItem>
            <TabItem Header="Watermarks" Margin="0,0,0,0">
                <Grid x:Name="watermarkgrid" Background="#FF9FCAEA">
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition/>
                    </Grid.ColumnDefinitions>
                    <Button x:Name="selectoverlayfile" Content="Select File" HorizontalAlignment="Left" Margin="53,169,0,0" VerticalAlignment="Top" Width="66"/>
                    <TextBlock HorizontalAlignment="Left" Margin="152,152,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                    <TextBlock HorizontalAlignment="Left" Margin="222,152,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top"/>
                    <TextBlock x:Name="OverlayFileSize" HorizontalAlignment="Left" Margin="297,152,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="34" RenderTransformOrigin="0.476,0.444"/>
                    <Button x:Name="removeoverlayfile" Content="X" HorizontalAlignment="Left" Margin="124,169,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20"/>
                    <TextBox x:Name="OverlayFilePath" HorizontalAlignment="Left" Margin="148,170,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568"/>
                    <TextBlock x:Name="overlaypathwarning" HorizontalAlignment="Left" Margin="414,153,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <Button x:Name="view_overlayfilepath" Content="View File" HorizontalAlignment="Left" Margin="718,169,0,0" VerticalAlignment="Top" Width="68"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Watermarks" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="21" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="925" Height="39"><Run Text="Here you can selectively apply watermark page backgrounds as either an overlay or underlay text element.  In this version, t"/><Run Text="he watermark is applied throughout the entire document (i.e., to all pages)."/></TextBlock>
                    <Button x:Name="overlaygo" Content="GO" HorizontalAlignment="Left" Margin="719,221,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16"/>
                    <TextBlock HorizontalAlignment="Left" Margin="722,292,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center"/>
                    <TextBlock x:Name="jobnumber5" HorizontalAlignment="Left" Margin="722,308,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White"/>
                    <RadioButton x:Name="overlayoption" Content="For a PDF with many images." HorizontalAlignment="Left" Margin="122,255,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox10" Tag="complex"/>
                    <RadioButton x:Name="underlayoption" Content="For more text based PDF's" HorizontalAlignment="Left" Margin="122,298,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox10" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="326,226,0,0" TextWrapping="Wrap" Text="Options for standard portait PDF's" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5"/>
                    <TextBlock HorizontalAlignment="Left" Margin="572,226,0,0" TextWrapping="Wrap" Text="Options for PPT PDF's" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <RadioButton x:Name="OverlayRadioDraft" Content="DRAFT" HorizontalAlignment="Left" Margin="324,253,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioReview" Content="FOR REVIEW" HorizontalAlignment="Left" Margin="324,273,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioFinal" Content="FINAL" HorizontalAlignment="Left" Margin="324,293,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioArchived" Content="ARCHIVED" HorizontalAlignment="Left" Margin="324,313,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioConfidential" Content="CONFIDENTIAL" HorizontalAlignment="Left" Margin="422,253,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioMostconfidential" Content="MOST CONFIDENTIAL" HorizontalAlignment="Left" Margin="422,273,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayRadioDontCopy" Content="DO NOT COPY" HorizontalAlignment="Left" Margin="422,293,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11"/>
                    <RadioButton x:Name="OverlayPPTDraft" Content="DRAFT - PPTX" HorizontalAlignment="Left" Margin="570,253,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11" Tag="complex"/>
                    <RadioButton x:Name="OverlayPPTReview" Content="FOR REVIEW - PPTX" HorizontalAlignment="Left" Margin="570,273,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11" Tag="complex"/>
                    <RadioButton x:Name="OverlayPPTFinal" Content="FINAL - PPTX" HorizontalAlignment="Left" Margin="570,293,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11" Tag="complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="122" Margin="116,214,0,0" Stroke="White" VerticalAlignment="Top" Width="188" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="128,207,0,0" TextWrapping="Wrap" Text="Select watermark method" VerticalAlignment="Top" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="123" Margin="318,214,0,0" Stroke="White" VerticalAlignment="Top" Width="384" Tag="simple_sh"/>
                    <TextBlock HorizontalAlignment="Left" Margin="326,207,0,0" TextWrapping="Wrap" Text="Select watermark" VerticalAlignment="Top" Background="#FF9FCAEA" Panel.ZIndex="5"/>
                    <TextBlock HorizontalAlignment="Left" Margin="126,235,0,0" TextWrapping="Wrap" Text="Overlay" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="126,277,0,0" TextWrapping="Wrap" Text="Underlay" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <RadioButton x:Name="OverlayRadioDestroy" Content="DESTROY" HorizontalAlignment="Left" Margin="422,313,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11" IsEnabled="False"/>
                    <RadioButton x:Name="OverlayPPTDestroy" Content="DESTROY - PPTX" HorizontalAlignment="Left" Margin="570,313,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox11" IsEnabled="False" Tag="complex"/>
                    <Button x:Name="HelpPopupWatermark" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                </Grid>
            </TabItem>
            <TabItem Header="Multi-File" Margin="0,0,0,0">
                <Grid x:Name="multifilegrid" Background="#FF9FCAEA">
                    <Grid.RowDefinitions>
                        <RowDefinition/>
                    </Grid.RowDefinitions>
                    <Grid.ColumnDefinitions>
                        <ColumnDefinition/>
                    </Grid.ColumnDefinitions>
                    <Button x:Name="selectmultifile" Content="Select File" HorizontalAlignment="Left" Margin="53,282,0,0" VerticalAlignment="Top" Width="95" IsEnabled="False" Tag="multifile1_simple_mu_-64_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="180,265,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold" Tag="simple_mu_-64_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="250,265,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top" Tag="simple_mu_-64_U"/>
                    <TextBlock x:Name="MultiInsertsourcefilesize" HorizontalAlignment="Left" Margin="325,265,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="21" RenderTransformOrigin="0.476,0.444" Tag="simple_mu_-64_U"/>
                    <Button x:Name="removemultifile" Content="X" HorizontalAlignment="Left" Margin="153,282,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" IsEnabled="False" Tag="multifile1_simple_mu_-64_U"/>
                    <TextBox x:Name="MultiInsertsourcefile" HorizontalAlignment="Left" Margin="176,283,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" IsEnabled="False" Tag="multifile1_simple_mu_-64_U"/>
                    <TextBlock x:Name="multisource_pathwarning" HorizontalAlignment="Left" Margin="442,266,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible" Tag="simple_mu_-64_U"/>
                    <Button x:Name="view_MultiInsertsourcefile" Content="View File" HorizontalAlignment="Left" Margin="746,282,0,0" VerticalAlignment="Top" Width="68" IsEnabled="False" Tag="multifile1_simple_mu_-64_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Multi-File Operations" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="21" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="925" Height="39" Text="Select the folder where you will execute the same operation on all PDF files within that folder, and optionally all sub-folders."/>
                    <Button x:Name="multifilego" Content="GO" HorizontalAlignment="Left" Margin="841,232,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16" IsEnabled="False" Tag="simple_mu_-64_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="844,304,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center" Tag="simple_mu_-64_U"/>
                    <TextBlock x:Name="jobnumber6" HorizontalAlignment="Left" Margin="844,355,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White" Tag="simple_mu_-68_U"/>
                    <TextBlock x:Name="jobnumber7" HorizontalAlignment="Left" Margin="844,470,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White" Tag="simple_mu_-118_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="828,338,0,0" TextWrapping="Wrap" Text="Multi Page Insert" VerticalAlignment="Top" Width="96" TextAlignment="Center" Foreground="Black" Tag="simple_mu_-68_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="827,435,0,0" TextWrapping="Wrap" Text="Multi file watermarking" VerticalAlignment="Top" Width="99" TextAlignment="Center" Foreground="Black" Height="32" Tag="simple_mu_-118_U"/>
                    <RadioButton x:Name="MultiOverlayOption" Content="For PDF's with many images." HorizontalAlignment="Left" Margin="193,446,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox14" IsEnabled="False" Tag="multifile2_complex"/>
                    <RadioButton x:Name="MultiUnderlayOption" Content="For more text based PDF's" HorizontalAlignment="Left" Margin="193,489,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox14" IsEnabled="False" Tag="multifile2_complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="385,417,0,0" TextWrapping="Wrap" Text="Options for standard portait PDF's" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="simple_mu_-154_U_simple_ml_-188_L"/>
                    <TextBlock HorizontalAlignment="Left" Margin="631,417,0,0" TextWrapping="Wrap" Text="Options for PPT PDF's" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <RadioButton x:Name="MultiOverlayDraft" Content="DRAFT" HorizontalAlignment="Left" Margin="390,444,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayReview" Content="FOR REVIEW" HorizontalAlignment="Left" Margin="390,464,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayFinal" Content="FINAL" HorizontalAlignment="Left" Margin="390,484,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayArchived" Content="ARCHIVED" HorizontalAlignment="Left" Margin="390,504,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <RadioButton x:Name="MultiOverlayConfidential" Content="CONFIDENTIAL" HorizontalAlignment="Left" Margin="483,444,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayMostConfidential" Content="MOST CONFIDENTIAL" HorizontalAlignment="Left" Margin="482,464,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayDontCopy" Content="DO NOT COPY" HorizontalAlignment="Left" Margin="483,484,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_simple_mu_-154_U_simple_ml_-188_L"/>
                    <RadioButton x:Name="MultiOverlayPPTDraft" Content="DRAFT - PPTX" HorizontalAlignment="Left" Margin="629,444,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <RadioButton x:Name="MultiOverlayPPTReview" Content="FOR REVIEW - PPTX" HorizontalAlignment="Left" Margin="629,464,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <RadioButton x:Name="MultiOverlayPPTFinal" Content="FINAL - PPTX" HorizontalAlignment="Left" Margin="629,484,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="122" Margin="187,405,0,0" Stroke="White" VerticalAlignment="Top" Width="188" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="199,396,0,0" TextWrapping="Wrap" Text="Select watermark method" VerticalAlignment="Top" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <Rectangle HorizontalAlignment="Left" Height="122" Margin="380,405,0,0" Stroke="White" VerticalAlignment="Top" Width="384" Tag="simple_mu_-154_U_simple_rh_-24_H_simple_sw_-138_W_simple_ml_-188_L"/>
                    <TextBlock HorizontalAlignment="Left" Margin="389,396,0,0" TextWrapping="Wrap" Text="Select watermark" VerticalAlignment="Top" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="simple_mu_-154_U_simple_ml_-188_L"/>
                    <TextBlock HorizontalAlignment="Left" Margin="197,426,0,0" TextWrapping="Wrap" Text="Overlay" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="197,468,0,0" TextWrapping="Wrap" Text="Underlay" VerticalAlignment="Top" FontWeight="Bold" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="complex"/>
                    <RadioButton x:Name="MultiOverlayDestroy" Content="DESTROY" HorizontalAlignment="Left" Margin="483,504,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <RadioButton x:Name="MultiOverlayPPTDestroy" Content="DESTROY - PPTX" HorizontalAlignment="Left" Margin="629,504,0,0" VerticalAlignment="Top" Panel.ZIndex="5" GroupName="groupbox15" IsEnabled="False" Tag="multifile2_complex"/>
                    <Button x:Name="multifilefolderselect" Content="Source Folder" HorizontalAlignment="Left" Margin="53,116,0,0" VerticalAlignment="Top" Width="95"/>
                    <Button x:Name="removemultifilefolder" Content="X" HorizontalAlignment="Left" Margin="153,116,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20"/>
                    <TextBox x:Name="multifilefolderpath" HorizontalAlignment="Left" Margin="176,117,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="556"/>
                    <Rectangle HorizontalAlignment="Left" Height="318" Margin="36,232,0,0" Stroke="White" VerticalAlignment="Top" Width="788" Panel.ZIndex="-1" Tag="simple_mu_-64_U_simple_rh_-115_H"/>
                    <TextBlock HorizontalAlignment="Left" Margin="53,225,0,0" TextWrapping="Wrap" Text="Select Action" VerticalAlignment="Top" Background="#FF9FCAEA" Panel.ZIndex="5" Tag="simple_mu_-64_U"/>
                    <RadioButton x:Name="multifileinsert" Content="Insert content from this file" HorizontalAlignment="Left" Margin="53,247,0,0" VerticalAlignment="Top" FontWeight="Bold" GroupName="groupbox12" IsEnabled="False" Tag="simple_mu_-64_U"/>
                    <TextBox x:Name="MultiFilePageSelection" HorizontalAlignment="Left" Margin="131,311,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="205" IsEnabled="False" Tag="multifile1_complex"/>
                    <RadioButton x:Name="MultiInsertLocation_Start" Content="At the start" HorizontalAlignment="Left" Margin="465,326,0,0" VerticalAlignment="Top" Width="82" GroupName="groupbox13" Panel.ZIndex="22" IsEnabled="False" Tag="multifile1_simple_mu_-61_U"/>
                    <RadioButton x:Name="Multiinsertlocation_before" Content="before or" HorizontalAlignment="Left" Margin="465,347,0,0" VerticalAlignment="Top" Width="70" GroupName="groupbox13" Panel.ZIndex="22" IsEnabled="False" Tag="multifile1_complex"/>
                    <RadioButton x:Name="MultiInsertLocation_End" Content="At the end" HorizontalAlignment="Left" Margin="551,326,0,0" VerticalAlignment="Top" Width="81" GroupName="groupbox13" Panel.ZIndex="22" RenderTransformOrigin="0.5,0.5" IsChecked="True" IsEnabled="False" Tag="multifile1_simple_mu_-61_U"/>
                    <RadioButton x:Name="multiinsertlocation_after" Content="after this page no. =&gt;*" HorizontalAlignment="Left" Margin="540,347,0,0" VerticalAlignment="Top" Width="144" GroupName="groupbox13" Panel.ZIndex="22" IsEnabled="False" Tag="multifile1_complex"/>
                    <TextBox x:Name="MultiFilesPageNo" HorizontalAlignment="Left" Margin="689,346,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="67" Panel.ZIndex="22" IsEnabled="False" Tag="complex"/>
                    <Rectangle x:Name="multiwhitebox" HorizontalAlignment="Left" Height="59" Margin="460,312,0,0" Stroke="White" VerticalAlignment="Top" Width="304" Panel.ZIndex="21" Tag="simple_mu_-61_U_simple_rh_-19_H__simple_sw_-132_W"/>
                    <TextBlock HorizontalAlignment="Left" Margin="473,304,0,0" TextWrapping="Wrap" Text="Insert pages in selected files:" VerticalAlignment="Top" Width="159" Background="#FF9FCAEA" Panel.ZIndex="22" Tag="simple_mu_-61_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="56,312,0,0" TextWrapping="Wrap" Text="Page ranges:" VerticalAlignment="Top" Width="68" Tag="complex"/>
                    <RadioButton x:Name="multifilewatermark" Content="Watermark file(s)" HorizontalAlignment="Left" Margin="53,385,0,0" VerticalAlignment="Top" FontWeight="Bold" GroupName="groupbox12" IsEnabled="False" Tag="simple_mu_-138_U"/>
                    <TextBlock HorizontalAlignment="Left" Margin="686,315,0,0" TextWrapping="Wrap" Text="Single number only." VerticalAlignment="Top" Panel.ZIndex="22" Width="74" TextAlignment="Center" Tag="complex"/>
                    <CheckBox x:Name="includesubfolders" Content="Include sub-folders?" HorizontalAlignment="Left" Margin="738,119,0,0" VerticalAlignment="Top"/>
                    <TextBlock x:Name="multifilepathwarning" HorizontalAlignment="Left" Margin="412,100,0,0" TextWrapping="Wrap" Text="Please note: This folder does not exist! Please re-select." VerticalAlignment="Top" Width="324" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <Button x:Name="ShowPageHelp4" Content="?" HorizontalAlignment="Left" Margin="340,310,0,0" VerticalAlignment="Top" Width="20" Tag="multifile1_complex"/>
                    <CheckBox x:Name="MultiInsertAsTyped" Content="Use as-is" HorizontalAlignment="Left" Margin="367,312,0,0" VerticalAlignment="Top" IsEnabled="False" Tag="multifile1_complex"/>
                    <Button x:Name="multifilefolderoutputselect" Content="Output Folder" HorizontalAlignment="Left" Margin="53,183,0,0" VerticalAlignment="Top" Width="95" BorderThickness="1,1,1,1" Tag="complex"/>
                    <Button x:Name="removemultifilefolderoutput" Content="X" HorizontalAlignment="Left" Margin="153,183,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="complex"/>
                    <TextBox x:Name="multifilefolderoutputpath" HorizontalAlignment="Left" Margin="176,184,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="556" Tag="complex"/>
                    <CheckBox x:Name="useasroot" Content="Use as Source root folder?" HorizontalAlignment="Left" Margin="738,186,0,0" VerticalAlignment="Top" Tag="complex"/>
                    <TextBlock x:Name="multifileoutputpathwarning" HorizontalAlignment="Left" Margin="412,167,0,0" TextWrapping="Wrap" Text="Please note: This folder does not exist! Please re-select." VerticalAlignment="Top" Width="324" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <TextBlock HorizontalAlignment="Left" Margin="758,203,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="215" Text="If not, recreate source root as sub-folder" Tag="complex"/>
                    <TextBlock HorizontalAlignment="Left" Margin="132,334,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="302" Text="If &quot;Page ranges&quot; is left empty, the whole file is inserted.  Select &quot;Use as-is&quot; if you understand QPDF parameters." Height="37" Tag="complex"/>
                    <CheckBox x:Name="multifileoverwrite" Content="Overwrite originals?" HorizontalAlignment="Left" Margin="177,139,0,0" VerticalAlignment="Top" IsChecked="False" Tag="complex"/>
                    <CheckBox x:Name="multifilerename" Content="Rename new versions?" HorizontalAlignment="Left" Margin="309,139,0,0" VerticalAlignment="Top" Tag=""/>
                    <RadioButton x:Name="multifilerenameprefix" Content="Prefix" HorizontalAlignment="Left" Margin="459,140,0,0" VerticalAlignment="Top" Width="53" GroupName="groupbox16" Panel.ZIndex="22" IsEnabled="False" Tag=""/>
                    <RadioButton x:Name="multifilerenamesuffix" Content="Suffix" HorizontalAlignment="Left" Margin="514,140,0,0" VerticalAlignment="Top" Width="54" GroupName="groupbox16" Panel.ZIndex="22" IsEnabled="False"/>
                    <TextBox x:Name="multifilerenametext" HorizontalAlignment="Left" Margin="604,140,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="128" Panel.ZIndex="22" IsEnabled="False"/>
                    <TextBlock HorizontalAlignment="Left" Margin="575,139,0,0" TextWrapping="Wrap" Text="Text:" VerticalAlignment="Top"/>
                    <TextBlock HorizontalAlignment="Left" Margin="741,140,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="243" Text="NB: Suffix includes an underscore separator."/>
                    <TextBlock HorizontalAlignment="Left" Margin="305,374,0,0" TextWrapping="Wrap" Text="* With inserting, files with less pages than the page specified will be skipped" VerticalAlignment="Top" Width="458" TextAlignment="Right" Tag="complex"/>
                    <Button x:Name="HelpPopupMultiFile" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                    <TextBlock HorizontalAlignment="Left" Margin="741,156,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="243" Text="NB: Prefix includes an underscore separator." Tag="complex"/>
                </Grid>
            </TabItem>
            <TabItem Header="Attachments" Margin="-2,0,-2,0">
                <Grid x:Name="attachmentgrid" Background="#FF9FCAEA">
                    <Button x:Name="selectattachmentfile" Content="Select Target File" HorizontalAlignment="Left" Margin="53,169,0,0" VerticalAlignment="Top" Width="95"/>
                    <TextBlock HorizontalAlignment="Left" Margin="178,152,0,0" TextWrapping="Wrap" Text="File Details:" VerticalAlignment="Top" FontWeight="Bold"/>
                    <TextBlock HorizontalAlignment="Left" Margin="250,152,0,0" TextWrapping="Wrap" Text="No. of pages:" VerticalAlignment="Top"/>
                    <TextBlock x:Name="attachmentfilesize" HorizontalAlignment="Left" Margin="331,152,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="33" RenderTransformOrigin="0.476,0.444"/>
                    <Button x:Name="Removeattachmentfile" Content="X" HorizontalAlignment="Left" Margin="153,169,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20"/>
                    <TextBox x:Name="attachmentfile" HorizontalAlignment="Left" Margin="176,170,0,0" VerticalAlignment="Top" Width="568" Height="18"/>
                    <TextBlock x:Name="attachmentpathwarning" HorizontalAlignment="Left" Margin="442,153,0,0" TextWrapping="Wrap" Text="Please note: This file does not exist! Please re-select." VerticalAlignment="Top" Width="302" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <Button x:Name="view_attachmentfile" Content="View File" HorizontalAlignment="Left" Margin="746,169,0,0" VerticalAlignment="Top" Width="68"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="PDF Attachments" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="21" FontSize="14"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,73,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="925" Height="39" Text="Here you can add and remove PDF attachments to and from a PDF file. The use case for this is to add PDF attachments which are embedded in a source file as objects (vis-a-vis Microsoft word) but which are then not accessible when reading.  By including them as attachments, the reader has access to those embedded docs in the PDF reader."/>
                    <TextBlock HorizontalAlignment="Left" Margin="178,190,0,0" TextWrapping="Wrap" Text="Number of attachments:" VerticalAlignment="Top" Width="179"/>
                    <TextBlock x:Name="currentattachments" HorizontalAlignment="Left" Margin="331,190,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="33"/>
                    <Button x:Name="attachmentsgo" Content="GO" HorizontalAlignment="Left" Margin="840,170,0,0" VerticalAlignment="Top" Width="67" Height="66" FontWeight="Bold" FontSize="16"/>
                    <TextBlock HorizontalAlignment="Left" Margin="843,237,0,0" TextWrapping="Wrap" Text="Jobs Run" VerticalAlignment="Top" Width="61" TextAlignment="Center"/>
                    <TextBlock x:Name="jobnumber8" HorizontalAlignment="Left" Margin="843,253,0,0" TextWrapping="Wrap" Text="00000" VerticalAlignment="Top" Width="61" TextAlignment="Center" Foreground="White"/>
                    <TextBlock HorizontalAlignment="Left" Margin="178,281,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="616" Height="42" Text="NB: The PDF files in the selected attachment folder are included as PDF attachments into the target file.  They are currently added in the order in which they appear in the attachments folder (typically alphabetically)"/>
                    <Button x:Name="HelpPopupattachment" Content="Help" HorizontalAlignment="Left" Margin="942,7,0,0" VerticalAlignment="Top" Width="30" Height="30" FontSize="10" Background="#FF19D747"/>
                    <Button x:Name="attachmentfolderselect" Content="Attachments" HorizontalAlignment="Left" Margin="53,229,0,0" VerticalAlignment="Top" Width="95" BorderThickness="1,1,1,1" Tag="attachmenttag1"/>
                    <Button x:Name="removeattachmentfolder" Content="X" HorizontalAlignment="Left" Margin="153,229,0,0" VerticalAlignment="Top" FontWeight="Bold" Width="20" Tag="attachmenttag1"/>
                    <TextBox x:Name="attachmentfolderpath" HorizontalAlignment="Left" Margin="176,230,0,0" TextWrapping="NoWrap" VerticalAlignment="Top" Width="568" Tag="attachmenttag1"/>
                    <TextBlock x:Name="newattachmentspathwarning" HorizontalAlignment="Left" Margin="425,213,0,0" TextWrapping="Wrap" Text="Please note: This folder does not exist! Please re-select." VerticalAlignment="Top" Width="324" Foreground="Red" FontWeight="Bold" Visibility="visible"/>
                    <TextBlock HorizontalAlignment="Left" Margin="178,252,0,0" TextWrapping="Wrap" Text="Number of attachments to add:" VerticalAlignment="Top" Width="179"/>
                    <TextBlock x:Name="newattachments" HorizontalAlignment="Left" Margin="331,252,0,0" TextWrapping="Wrap" TextAlignment="Right" Text="0" VerticalAlignment="Top" Width="33" Tag="attachmenttag1"/>
                    <CheckBox x:Name="removeattachments" HorizontalAlignment="Left" Height="15" Margin="799,192,0,0" VerticalAlignment="Top" Width="15"/>
                    <TextBlock HorizontalAlignment="Left" Margin="478,190,0,0" TextWrapping="Wrap" Text="Remove attachments from this file (they are not extracted!):" VerticalAlignment="Top" Width="321"/>
                    <TextBlock HorizontalAlignment="Left" Margin="178,328,0,0" TextWrapping="Wrap" Text="Current Attachments" VerticalAlignment="Top" Width="154"/>
                    <ListView x:Name="AttachmentlistView" HorizontalAlignment="Left" Height="150" Margin="178,349,0,0" VerticalAlignment="Top" Width="566" SelectionMode="Multiple" Background="White">
                        <ListView.View>
                            <GridView>
                                <GridViewColumn Header="Attachment Name" DisplayMemberBinding ="{Binding AttachmentName}" Width="560"/>
                            </GridView>
                        </ListView.View>
                    </ListView>
                    <Button x:Name="ExtractAttachments" Content="Extract Selected Attachments" HorizontalAlignment="Left" Margin="178,504,0,0" VerticalAlignment="Top" Width="566" Background="White"/>
                    <Label Content="Select one or more of the attachments and click &quot;Extract&quot;" HorizontalAlignment="Left" Margin="305,519,0,0" VerticalAlignment="Top"/>
                </Grid>
            </TabItem>
            <TabItem Header="Page Help" Margin="0,0,0,0">
                <Grid x:Name="helpgrid" Background="#FF9FCAEA">
                    <Image x:Name="helpimage" HorizontalAlignment="Left" Height="303" Margin="184,119,0,0" VerticalAlignment="Top" Width="617" IsEnabled="False"/>
                    <Button x:Name="helpbackbutton" Content="Go Back" HorizontalAlignment="Left" Margin="51,173,0,0" VerticalAlignment="Top" Width="92" Height="19"/>
                </Grid>
            </TabItem>
            <TabItem Header="Log" Margin="0,0,0,0">
                <Grid x:Name="loggrid" Background="#FF9FCAEA">
                    <TextBlock x:Name="statustext_log" HorizontalAlignment="Center" Height="431" Margin="0,87,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Width="882" Foreground="Black" Background="{DynamicResource {x:Static SystemColors.ActiveCaptionBrushKey}}"/>
                    <TextBlock HorizontalAlignment="Left" Margin="15,44,0,0" TextWrapping="Wrap" Text="Action Processing Messages" VerticalAlignment="Top" Width="209" FontWeight="Bold" Height="21" FontSize="14"/>
                    <Button x:Name="LogClearButton" Content="Clear" HorizontalAlignment="Left" Margin="403,540,0,0" VerticalAlignment="Top" Width="92"/>
                    <Button x:Name="LogCopyToClipBoard" Content="Copy to Clipboard" HorizontalAlignment="Left" Margin="511,540,0,0" VerticalAlignment="Top" Width="133"/>
                </Grid>
            </TabItem>
            <TabItem Header="About" Margin="0,0,0,0">
                <Grid x:Name="aboutgrid" Background="#FF9FCAEA">
                    <Grid Background="#FF9FCAEA">
                        <TextBlock HorizontalAlignment="Center" Height="61" Margin="0,21,0,0" TextWrapping="Wrap" Text="PDF Tool ZZZZZZZ" VerticalAlignment="Top" Width="448" FontSize="48" TextAlignment="Center" FontFamily="Segoe UI Black"/>
                        <TextBlock HorizontalAlignment="Left" Margin="65,107,0,0" TextWrapping="Wrap" VerticalAlignment="Top" Height="417" Width="867" FontSize="16"><Run Text="The PDF Tool provides a user friendly interface on top of the opensource PDF library QPDF. You can find information on that here:                                        Please note, some options are not yet supported. See details in the README.MD file."/><LineBreak/><Run/><LineBreak/><Run Text="Licensed under the Apache License, Version 2.0 (the &quot;License&quot;); you may not use this file except in compliance with the License. You may obtain a copy of the License at                                                                              Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an &quot;AS IS&quot; BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.  See the License for the specific language governing permissions and limitations under the License."/><LineBreak/><Run/><LineBreak/><Run Text="General Conditions of use."/><LineBreak/><Run/><LineBreak/><Run Text="THE SOFTWARE IS PROVIDED &quot;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE."/><LineBreak/><Run/><LineBreak/><Run Text="For more info on this tool - please contact the author: Robert.Tucker@ing.com. Upload bug reports here: "/></TextBlock>
                        <TextBlock x:Name="helpqpdfdocs" HorizontalAlignment="Left" Margin="143,128,0,0" TextWrapping="Wrap" VerticalAlignment="Top" FontSize="16" Width="159">
                                <Hyperlink NavigateUri="https://qpdf.readthedocs.io/en/stable/">QPDF Documentation</Hyperlink>
                        </TextBlock>
                        <TextBlock x:Name="helpapachelicence" HorizontalAlignment="Left" Margin="415,192,0,0" TextWrapping="Wrap" VerticalAlignment="Top" FontSize="16" Width="335">
                                <Hyperlink NavigateUri="http://www.apache.org/licenses/LICENSE-2.0">http://www.apache.org/licenses/LICENSE-2.0</Hyperlink>
                        </TextBlock>
                        <TextBlock x:Name="helpfeedback" HorizontalAlignment="Left" Margin="806,470,0,0" TextWrapping="Wrap" VerticalAlignment="Top" FontSize="16" Width="83">
                                <Hyperlink NavigateUri="https://forms.microsoft.com/e/EcjWGYu3MV">Feedback</Hyperlink>
                        </TextBlock>
                    </Grid>
                </Grid>
            </TabItem>
        </TabControl>
        <Rectangle Width="1" Height="1"></Rectangle>
    </Grid>
</Window>
"@ 

$inputXML = $inputXML.Replace('<Rectangle Width="1" Height="1"></Rectangle>',$Allpopups)
$inputXML = $inputXML -replace 'mc:Ignorable="d"','' -replace "x:N",'N' -replace '^<Win.*', '<Window' -replace 'ZZZZZZZ', "$Version"
$inputXML = $inputXML -replace 'COPYRIGHT',''
[void][System.Reflection.Assembly]::LoadWithPartialName('presentationframework')

[xml]$XAML = $inputXML

#---------------------- Read XAML
 
$reader=(New-Object System.Xml.XmlNodeReader $xaml)
try{
    $Form=[Windows.Markup.XamlReader]::Load( $reader )
    $Form.Add_ContentRendered({    
        $Form.Activate()
        formloaded   
    })
}
catch{
    Write-Warning "Unable to parse XML, with error: $($Error[0])`n Ensure that there are NO SelectionChanged or TextChanged properties in your textboxes (PowerShell cannot process them)"
    throw
}
 
#===========================================================================
#---------------------- Load XAML Objects In PowerShell
#===========================================================================
  
$xaml.SelectNodes("//*[@Name]") | ForEach-Object {
    #%{"trying item $($_.Name)";
    try {Set-Variable -Name "WPF$($_.Name)" -Value $Form.FindName($_.Name) -ErrorAction Stop}
    catch{throw}
    }
Function Get-FormVariables{
if ($global:ReadmeDisplay -ne $true){Write-host "If you need to reference this display again, run Get-FormVariables" -ForegroundColor Yellow;$global:ReadmeDisplay=$true}
write-host "Found the following interactable elements from our form" -ForegroundColor Cyan
get-variable WPF*
}
 
#Get-FormVariables
#Get-Variable mergefile*
# set help image

#---------------------- Setup Help image to help tab.
$helpBase64 = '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RRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguWP7Ut/wDpp/35f/Cj+1Lf/pp/35f/AAqvRRYLlj+1Lf8A6af9+X/wo/tS3/6af9+X/wAKr0UWC5Y/tS3/AOmn/fl/8KP7Ut/+mn/fl/8ACq9FFguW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G64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/+JosFzUorL3XH/P1J/3yn/xNG64/5+pP++U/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'
$bitmap = New-Object System.Windows.Media.Imaging.BitmapImage
$bitmap.BeginInit()
$bitmap.StreamSource = [System.IO.MemoryStream][System.Convert]::FromBase64String($helpbase64)
$bitmap.EndInit()
$bitmap.Freeze()
$WPFhelpimage.source = $bitmap
#---------------------- Setup Help image to help tab.

#----------------------  General Functions
Function SetLoggingSets () {

# individual log variable table format is - @{name = "<variable name>";results = <actual variable name with $>;format = '<format we expect>';specifier = '<variable attribute>'}

# Extract Pages - in-play variables
$1001=@{n="selected_insert_sourcefile1";r=$Global:selected_insert_sourcefile1;f='string';s=''}
$1002=@{n="WPFinsert_sourcefile1Size";r=$WPFinsert_sourcefile1Size.text;f='number';s='text'}
$1003=@{n="WPFFile1PageSelection";r=$WPFFile1PageSelection.text;f='string';s='text';}
$1004=@{n="rangeStrings";r=$Global:rangeStrings.Extract;f='string';s='extract';}
$1005=@{n="rangeStrings";r=$Global:rangeStrings.Remove;f='string';s='remove';}
$1006=@{n="WPFextractedFileName";r=$WPFextractedFileName.text;f='number';s='text'}        
$1007=@{n="Output_path";r=$Global:Output_path;f='string';s=''}
$1008=@{n="DestinationDefault";r=$Global:DestinationDefault;f='string'; s=''}
$1009=@{n="WPFExtractAsTyped";r=$WPFExtractAsTyped.Ischecked;f='boolean';s='IsChecked'}
$1010=@{n="WPFRemoveLeave_Remove";r=$WPFRemoveLeave_Remove.IsChecked;f='boolean';s='IsChecked'}
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

# Copy Pages - in-play variables
#$1001=@{n="selected_insert_sourcefile1";r=$Global:selected_insert_sourcefile1;f='string';s=''}
#$1002=@{n="WPFinsert_sourcefile1Size";r=$WPFinsert_sourcefile1Size.text;f='number';s='text'}
#$1006=@{n="WPFextractedFileName";r=$WPFextractedFileName.length;f='number';s='length'}        
#$1007=@{n="Output_path";r=$Global:Output_path;f='string';s=''}
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

$1012=@{n="selected_insert_sourcefile2";r=$Global:selected_insert_sourcefile2;f='string';s=''}
$1013=@{n="WPFinsert_sourcefile2Size";r=$WPFinsert_sourcefile2Size.text;f='number';s='text'}
$1014=@{n="WPFFile2PageSelection";r=$WPFFile2PageSelection.text;f='string';s='text';}
$1015=@{n="WPFFile1PageNo";r=$WPFFile1PageNo.text;f='string';s='text'}
$1016=@{n="rangeStrings";r=$Global:rangeStrings.Copy;f='string';s='copy';}
#$1017=@{n="WPFFile1PageNo";r=($WPFFile1PageNo.text).length;f='string';s='length'} #doesnt work
$1018=@{n="WPFCopyAsTyped";r=$WPFCopyAsTyped.Ischecked;f='boolean';s='IsChecked'}
$1019=@{n="WPFInsertLocation_start";r=$WPFInsertLocation_start.Ischecked;f='boolean';s='IsChecked'}
$1020=@{n="WPFInsertLocation_end";r=$WPFInsertLocation_end.Ischecked;f='boolean';s='IsChecked'}
$1021=@{n="WPFInsertLocation_before";r=$WPFInsertLocation_before.Ischecked;f='boolean';s='IsChecked'}
$1021=@{n="WPFInsertLocation_after";r=$WPFInsertLocation_after.Ischecked;f='boolean';s='IsChecked'}
$1022=@{n="WPFAfterCopy_Remove";r=$AfterCopy_Remove.Ischecked;f='boolean';s='IsChecked'}

# Merge files - in-play variables
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

$1023=@{n="WPFmergefile1";r=$WPFmergefile1.text;f='string';s='text'}
$1024=@{n="WPFmergefile2";r=$WPFmergefile2.text;f='string';s='text'}
$1025=@{n="WPFmergefile3";r=$WPFmergefile3.text;f='string';s='text'}
$1026=@{n="WPFmergefile4";r=$WPFmergefile4.text;f='string';s='text'}
$1027=@{n="WPFmergefile5";r=$WPFmergefile5.text;f='string';s='text'}
$1028=@{n="selectedfiles";r=$selectefiles;f='string';s=''}
$1029=@{n="Mergefileordertracking";r=$Mergefileordertracking;f='string';s=''}
$1030=@{n="Outputpath";r=$Outputpath;f='string';s=''}
$1067=@{n="WPFmergefolderfiles";r=$WPFmergefolderfiles.Ischecked;f='boolean';s='IsChecked'}
$1068=@{n="WPFmultimergefolderpath";r=$Global:multimergefolderpath;f='string';s=''}
$1069=@{n="WPFmergeincludesubfolders";r=$WPFmergeincludesubfolders.Ischecked;f='boolean';s='IsChecked'}
$1070=@{n="WPFmergereverseorder";r=$WPFmergereverseorder.Ischecked;f='boolean';s='IsChecked'}
$1071=@{n="WPFmergebydate";r=$WPFmergebydate.Ischecked;f='boolean';s='IsChecked'}
$1072=@{n="WPFmergebyname";r=$WPFmergebyname.Ischecked;f='boolean';s='IsChecked'}

# Rotate files - in-play variables
#$1007=@{n="Output_path";r=$Global:Output_path;f='string';s=''}
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

$1031=@{n="selected_rotatefilepath";r=$Global:selected_rotatefilepath;f='string';s=''}
$1032=@{n="WPFRotateValue";r=$WPFRotateValue.Selecteditem;f='string';s='selecteditem'}
$1033=@{n="WPFRotatePageSelection";r=$WPFRotatePageSelection.Text;f='string';s='text'}
$1034=@{n="rangeStrings";r=$Global:rangeStrings.unused;f='string';s='unused';}
$1035=@{n="rangeStrings";r=$Global:rangeStrings.rotate;f='string';s='rotate';}
$1036=@{n="WPFRotateDocument";r=$WPFRotateDocument.Ischecked;f='boolean';s='Ischecked'}
$1037=@{n="filelength";r=$filelength;f='string';s=''}
$1038=@{n="WPFrotatedFileName";r=$WPFrotatedFileName;f='string';s=''}

# Watermark single file - in-play variables
#$1007=@{n="Output_path";r=$Global:Output_path;f='string';s=''}
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

$1039=@{n="selected_overlayfilepath";r=$Global:selected_overlayfilepath;f='string';s=''}
$1040=@{n="Layoptionchosen";r=$Layoptionchosen;f='string';s=''}
$1041=@{n="watermarkfile";r=$watermarkfile;f='string';s=''}
$1042=@{n="fullwatermarkedoutputfilename";r=$fullwatermarkedoutputfilename;f='string';s=''}

# Multifile operations - in-play variables
#$1016=@{n="rangeStrings";r=$Global:rangeStrings.Copy;f='string';s='copy';}
#$1011=@{n="Params";r=$Global:Params;f='string';s=''}

$1043=@{n="Multifilefolderpath";r=$Global:Multifilefolderpath;f='string';s=''}
$1044=@{n="Multifilefolderoutputpath";r=$Global:Multifilefolderoutputpath;f='string';s=''}
$1045=@{n="selected_MultiInsertsourcefile";r=$Global:selected_MultiInsertsourcefile;f='string';s=''}
$1046=@{n="WPFmultifileoverwrite";r=$WPFmultifileoverwrite.IsChecked;f='boolean';s='Ischecked'}
$1047=@{n="WPFmultifileinsert";r=$WPFmultifileinsert.IsChecked;f='boolean';s='Ischecked'}
$1048=@{n="WPFmultiinsertlocation_after";r=$WPFmultiinsertlocation_after.IsChecked;f='boolean';s='Ischecked'}
$1049=@{n="WPFmultiinsertlocation_before";r=$WPFmultiinsertlocation_before.IsChecked;f='boolean';s='Ischecked'}
$1050=@{n="WPFmultiinsertlocation_start";r=$WPFmultiinsertlocation_start.IsChecked;f='boolean';s='Ischecked'}
$1051=@{n="WPFmultiinsertlocation_end";r=$WPFmultiinsertlocation_end.IsChecked;f='boolean';s='Ischecked'}
$1052=@{n="WPFMultiFilesPageNo";r=$WPFMultiFilesPageNo.text;f='string';s='text'}
$1053=@{n="WPFMultiFilePageSelection";r=$WPFMultiFilePageSelection.text;f='string';s='text'}
$1054=@{n="WPFmultifileinsert";r=$WPFmultifileinsert.ischecked;f='boolean';s='Ischecked'}
$1055=@{n="WPFmultifilewatermark";r=$WPFmultifilewatermark.ischecked;f='boolean';s='Ischecked'}
$1056=@{n="layoptionchosen";r=$layoptionchosen;f='string';s=''}
$1057=@{n="watermarkfile";r=$watermarkfile;f='string';s=''}
$1058=@{n="smallestpagenum";r=$smallestpagenum;f='string';s=''}
$1059=@{n="WPFmultifilerename";r=$WPFmultifilerename.IsChecked;f='boolean';s='Ischecked'}
$1060=@{n="WPFmultifilerenametext";r=$WPFmultifilerenametext.text;f='string';s='text'}
$1061=@{n="WPFincludesubfolders";r=$WPFincludesubfolders.ischecked;f='boolean';s='Ischecked'}
$1062=@{n="WPFmultifilerenameprefix";r=$WPFmultifilerenameprefix.ischecked;f='boolean';s='Ischecked'}
$1063=@{n="WPFmultifilerenamesuffix";r=$WPFmultifilerenamesuffix.ischecked;f='boolean';s='Ischecked'}
$1064=@{n="WPFuseasroot";r=$WPFuseasroot.ischecked;f='boolean';s='Ischecked'}
$1065=@{n="WPFmultifileoverwrite";r=$WPFmultifileoverwrite.ischecked;f='boolean';s='Ischecked'}
$1066=@{n="insertlocation";r=$insertlocation;f='string';s=''}

# Attachment operations - in-play variables
$1067=@{n="Attachmentfolderpath";r=$Global:attachmentfolderpath;f='string';s=''}
$1068=@{n="selected_attachmentfile";r=$Global:selected_attachmentfile;f='string';s=''}

# Set table of logging variables for log reporting
$Global:ExtractPagesLog = @{"01" = $1001;"02" = $1002;"03" = $1003;"04" = $1004;"05" = $1005;"06" = $1006;"07" = $1007;"08" = $1008;"09" = $1009;"10" = $1010}
$Global:CopyPagesLog = [ordered]@{"01" = $1001;"02" = $1002;"03" = $1006;"04" = $1007;"06" = $1012;"07" = $1013;"08" = $1014;"09" = $1015;"10" = $1016;"12" = $1018;"13" = $1019;"14" = $1020;"15" = $1021;"16" = $1022}
$Global:MergePagesLog = [ordered]@{"01" = $1023;"02" = $1024;"03" = $1025;"04" = $1026;"05" = $1027;"06" = $1028;"07" = $1029;"08" = $1030;"09" = $1067;"10" = $1068;"11" = $1069;"12" = $1070;"13" = $1071;"14" = $1072}
$Global:RotatePagesLog = [ordered]@{"01" = $1007;"03" = $1031;"04" = $1032;"05" = $1033;"06" = $1034;"07" = $1035;"08" = $1036;"09" = $1037;"10" = $1038}
$Global:WatermarkPagesLog = [ordered]@{"01" = $1007;"03" = $1039;"04" = $1040;"05" = $1041;"06" = $1042}
$Global:MultifilesLog = [ordered]@{"01" = $1016; `
                         "03" = $1043;"04" = $1044;"05" = $1045;"06" = $1046;"07" = $1047;"08" = $1048;"09" = $1049;"10" = $1050; `
                         "11" = $1051;"12" = $1052;"13" = $1053;"14" = $1054;"15" = $1055;"16" = $1056;"17" = $1057;"18" = $1058;"19" = $1059;"20" = $1060; `
                         "21" = $1061;"22" = $1062;"23" = $1063;"24" = $1064;"25" = $1065;"26" = $1066}
$Global:AttachmentsLog = [ordered]@{"01" = $1007;"03" = $1067;"04" = $1068}
}
Function Startjoblogging {
  param(
    [parameter(Mandatory=$true)] [string]$JobType,
    [parameter(Mandatory=$true)] [string]$JobNumber
  )

  $FileLogdate = Get-Date -format 'dd-MM-yyyy HH-mmm-ss'
  $global:logfile  = "$PSScriptRoot\job-transcripts\$JobNumber-$jobType-$FileLogdate.txt"
  New-Item -Path $global:logfile  -ItemType "file" -Force | out-null
  $Statmessage = "Job Type : $JobType, JobNumber : $Jobnumber"
  Add-content -path $Global:logfile $statmessage
  return
}
Function AppendJobEntryToLog {
  param(
    [parameter(Mandatory=$true)] [string]$ExecutionNumber
  )
  $Statmessage = "Joblist: $ExecutionNumber, Params: $Global:params"
  Add-content -path $Global:logfile $statmessage
}
Function AppendJobEntryErrorToLog {
  param(
    [parameter(Mandatory=$true)] [string]$ExecutionNumber,
        [parameter(Mandatory=$true)] [string]$ExitCode,
        [parameter(Mandatory=$true)] [string]$Iswarning
  )
  $Statmessage = "Joblist: $ExecutionNumber, Params: $Global:params"
  Add-content -path $Global:logfile $statmessage
  $FaultType = "Error"
  If($IsWarning) {$FaultType = "Warning"}
  $Statmessage = "Exit because of $FaultType with ExitCode: $ExitCode"
  Add-content -path $Global:logfile $statmessage
}
Function StopJobLogging () {
  $Statmessage = "End Job ========================================================"
  Add-content -path $Global:logfile $statmessage
  $global:logfile = $null
}
Function UpdateLogVars {
  param(
    [parameter(Mandatory=$true)] [hashtable]$ActionLogName
  )
    $changes = $ActionLogName.GetEnumerator() 
    $changes | foreach-object {
        $k = $_.key
        $n = $($_.value).n
        $s = $($_.value).s
        If($s) {
           $ActionLogName[$k]['r'] = $(Get-Variable "$n" -ValueOnly).$s
        } else {
           $ActionLogName[$k]['r'] = $(Get-Variable "$n" -ValueOnly)
        }
    }
}
Function VarDump {
  param(
    [parameter(Mandatory=$true)] [hashtable]$ActionLogName
  )
    #$ActionLogName.GetEnumerator() | Sort-Object Name | ForEach-Object { ForEach-Object {"{0}`t{1}" -f $($_.value).n,($($_.value).r -join ", ")} | Add-Content -path $Global:logfile}
    $ScriptContents = $ActionLogName.GetEnumerator()| Sort-Object Name
    $output = $ScriptContents | ForEach-Object { ForEach-Object {
                    if($($_.value).s) {
                        "{0}.{1}`t=`t{2}" -f $($_.value).n,$($_.value).s,($($_.value).r)
                    } else {
                        "{0}{1}`t=`t{2}" -f $($_.value).n,$($_.value).s,($($_.value).r)
                    }
             }
        }
    Add-Content -Path $Global:logfile -Value $output
    $Statmessage = "QPDF Execution params for Job:"
    Add-content -path $Global:logfile $statmessage
}
Function CleanGlobals () {
    #$env:Path = $Global:currentenv
	$Global:debug = $false # change for production
    $global:logfile = $null
    $Global:IsFirstTime = $null
    $global:ExtractPagesLog = $null
    $global:CopyPagesLog = $null
    $global:MergePagesLog = $null
    $global:RotatePagesLog = $null 
    $global:WatermarkPagesLog = $null
    $global:MultifilesLog = $null 
    
    $global:LastJobOutputfilepath = $null

	#$Global:ScriptPath = $null
    $Global:FileSelectionMethod	= $True #$True = Use standard file selection dalog - $False = Use Out-Gridview approach.
    $Global:KeepLastModifiedDate = $True #$True = For watermarking and page rotation, keep the originals files Last Modified Date
	$Global:SettingsFile = $null	
	$Global:Qpdf_Path = $null	
    $Global:Params = $null
    $Global:Source_path = $null
    $Global:Output_path = $null	
	$Global:DestinationDefault = [environment]::getfolderpath("mydocuments") # if the destination folder is not selected this be used as a failsafe
    $Global:selected_insert_sourcefile1 = $null
    $Global:selected_insert_sourcefile2 = $null	
    $Global:selected_mergefile1 = $null		
    $Global:selected_mergefile2 = $null		
	$Global:selected_mergefile3 = $null		
    $Global:selected_mergefile4 = $null		
    $Global:selected_mergefile5 = $null	
    $Global:multimergefolderpath = $null		    				
    $Global:selected_rotatefilepath = $null			
    $Global:selected_overlayfilepath = $null		
    $Global:selected_MultiInsertsourcefile = $null
    $Global:Multifilefolderpath = $null
    $Global:Multifilefolderoutputpath = $null
    $Global:Multifilesubfolders = $null
	$Global:MultiFileActionsReady = $null
    $Global:selected_attachmentfile = $null
    $Global:attachmentfolderpath = $null
    $Global:attachmenttoextract = $null

    $Global:TargetFile = $null
    $Global:TargetOutputFile = $null
    $Global:CurrentUser = $null
    $Global:RotatePageParams = $null
    $Global:RotateAngleParams = $null
    $Global:SplitPageParams = $null
    $Global:SplitPrefixParams = $null
    $Global:SplitPrefixTextParams = $null
    $Global:FontName = 'ING Me,10'
	$Global:FileDetails = @{}
	$Global:FileSizeTextboxes = @()
	$Global:FilePathWarnings = @()
	$Global:WarningMessages = @{}
	$Global:JobNumbers = @{}
	$Global:language = $null
	$Global:NextJob = 0
	$Global:tab = 0
	$Global:rangeStrings = [PSCustomObject]@{}
}
Function SetDefaults () {

    #Get Script path
    $Global:ScriptPath = $PSScriptRoot # => old method - dont use - [System.IO.Path]::GetDirectoryName($myInvocation.MyCommand.Definition)	
		
	#Setup messages
	AddMessages
	$Global:language = 'English' # options are:: English, Dutch, German, French
		
	# Check if pdfsettings.json exists and if not create it
	# write-host $PSScriptRoot
	CheckSettingsFile
	
	#Set defaults into relevant text fields	
	$SettingsObject = Get-Content -Path $Global:SettingsFile | ConvertFrom-Json	

	#get current defaults and display them
	# if we get this far then qpdfath should have been set
	FileDetails -fileid 'qpdf_path' -filepath $SettingsObject.qpdf_path -warningnumber 9 -update # Save it!
    $Global:Qpdf_Path = $SettingsObject.qpdf_path
    $WPFqpdf_Path.Text = $Global:Qpdf_Path	

	FileDetails -fileid 'source_path' -filepath $SettingsObject.source_path -warningnumber 10 -update
    $Global:Source_path = $SettingsObject.source_path
    $WPFSource_Path.Text = $Global:Source_path

	FileDetails -fileid 'output_path' -filepath $SettingsObject.output_path -warningnumber 11 -update
    $Global:output_path = $SettingsObject.output_path
	$WPFOutput_path.Text = $Global:Output_path

    # We also update the output path for multifile operations - we dont store this separately in the settings file for now
	FileDetails -fileid 'multifilefolderoutputpath' -filepath $SettingsObject.output_path -warningnumber 13 -update
    $Global:Multifilefolderoutputpath = $SettingsObject.output_path
    $WPFmultifilefolderoutputpath.text = $Global:Output_path

	# Check folders are still valid if not place warning!
	#if ($WPFqpdf_Path.Text) {$WPFqpdfpathwarning.visibility = if (!(checkPathExists($WPFqpdf_Path.Text))) {"visible"} else {"Hidden"} }
	#if ($WPFSource_Path.Text) {$WPFsourcepathwarning.visibility = if (!(checkPathExists($WPFSource_Path.Text))) {"visible"} else {"Hidden"}}
	#if ($WPFOutput_path.Text) {$WPFoutputpathwarning.visibility = if (!(checkPathExists($WPFOutput_path.Text))) {"visible"} else {"Hidden"}}	

	#Initialise job numbers throughout
    UpdateJobNumbers $true

    # trigger simplification
    $WPFHideChoices.RaiseEvent((New-Object -TypeName System.Windows.RoutedEventArgs -ArgumentList $([System.Windows.Controls.Button]::ClickEvent, $SimplifyHandler)))
	<# Check .\FormsFunctions.ps1 activity log and if not create it.
	if (!(Test-Path "C:\Share\sample.txt"))	{
   		New-Item -path "C:\Share" -name "sample.txt" -type "file" -value "first text content"
   		Write-Host "Created new file and text content added"
	} else {
  		Add-Content -path "C:\Share\sample.txt" -value "new text content"
  		Write-Host "File already exists and new text content added"
	}

	#$x = File $Global:Source_path
    #$WPFattachmentfilepath.text = $x
    #>
	
}       
Function UpdateSettings ($hashname,$hashvalue) {
	$a = Get-Content $Global:SettingsFile -raw | ConvertFrom-Json
    try {
    $a.$hashname = $hashvalue
    } catch {
		ShowMessagepopup $Global:WarningMessages.$Global:language.settingsfilecorrupt 3
    }
    Set-Content -Value ($a | ConvertTo-Json) -Path $Global:SettingsFile
}
Function AddSizeTextBoxes () {
	$Global:FileSizeTextboxes += $WPFinsert_sourcefile1Size #0
	$Global:FileSizeTextboxes += $WPFinsert_sourcefile2Size #1
	$Global:FileSizeTextboxes += $WPFmergefile1Size  #2
	$Global:FileSizeTextboxes += $WPFmergefile2Size  #3
	$Global:FileSizeTextboxes += $WPFmergefile3Size  #4
	$Global:FileSizeTextboxes += $WPFmergefile4Size  #5
	$Global:FileSizeTextboxes += $WPFmergefile5Size  #6
	$Global:FileSizeTextboxes += $WPFrotatefileSize  #7
	$Global:FileSizeTextboxes += $WPFoverlayfileSize  #8
	$Global:FileSizeTextboxes += $WPFMultiInsertsourcefilesize  #9
	$Global:FileSizeTextboxes += $WPFattachmentfilesize  #10
	$Global:FileSizeTextboxes += $WPFcurrentattachments  #11
	$Global:FileSizeTextboxes += $WPFnewattachments  #12
}
Function AddFilePathWarnings () {
	$Global:FilePathWarnings += $WPFfile1pathwarning #0
	$Global:FilePathWarnings += $WPFfile2pathwarning #1
	$Global:FilePathWarnings += $WPFmerge1pathwarning #2
	$Global:FilePathWarnings += $WPFmerge2pathwarning #3
	$Global:FilePathWarnings += $WPFmerge3pathwarning #4
	$Global:FilePathWarnings += $WPFmerge4pathwarning #5
	$Global:FilePathWarnings += $WPFmerge5pathwarning #6
	$Global:FilePathWarnings += $WPFrotatepathwarning #7
	$Global:FilePathWarnings += $WPFoverlaypathwarning #8
	$Global:FilePathWarnings += $WPFqpdfpathwarning #9
	$Global:FilePathWarnings += $WPFsourcepathwarning #10
	$Global:FilePathWarnings += $WPFoutputpathwarning #11
	$Global:FilePathWarnings += $WPFmultifilepathwarning #12
	$Global:FilePathWarnings += $WPFmultifileoutputpathwarning #13
	$Global:FilePathWarnings += $WPFmultisource_pathwarning #14
	$Global:FilePathWarnings += $WPFmultimergefilepathwarning #15
	$Global:FilePathWarnings += $WPFattachmentpathwarning #16
	$Global:FilePathWarnings += $WPFnewattachmentspathwarning #17
}
Function HideWarnings () {
#===========================================================================
# Hide the hidden warning fields
#===========================================================================
    $WPFoutputpathwarning.visibility = "hidden" #0
	$WPFsourcepathwarning.visibility = "hidden" #1
	$WPFqpdfpathwarning.visibility = "hidden" #2
	$WPFfile1pathwarning.visibility = "hidden" #3
	$WPFfile2pathwarning.visibility = "hidden" #4
	$WPFmerge1pathwarning.visibility = "hidden" #5
	$WPFmerge2pathwarning.visibility = "hidden" #6
	$WPFmerge3pathwarning.visibility = "hidden" #7
	$WPFmerge4pathwarning.visibility = "hidden" #8
	$WPFmerge5pathwarning.visibility = "hidden" #9
	$WPFrotatepathwarning.visibility = "hidden" #10
	$WPFoverlaypathwarning.visibility = "hidden" #11
	$WPFmultifilepathwarning.visibility = "hidden" #12
	$WPFmultifileoutputpathwarning.visibility = "hidden" #13
	$WPFmultisource_pathwarning.visibility = "hidden" #14
	$WPForderwarning.visibility = "hidden" #15
    $WPFmultimergefilepathwarning.visibility = "hidden" #16
    $WPFattachmentpathwarning.visibility = "hidden" #17
    $WPFnewattachmentspathwarning.visibility = "hidden" #18
}
Function HideFilePathwarning ($filepathfield) {
    $Global:FilePathWarnings[$Global:FileDetails[$filepathfield].boxnumber].visibility = "hidden"
}
Function AddMessages () {
#Multi-lingual messages

	$Global:WarningMessages = @{
		English = @{
            incompletedeployment = "INCOMPLETE DEPLOYMENT!!: Please ensure you have the QPDF directory deployed in the Apps folder!";
            gotolinknotworking = "Unable to open link that was clicked.  Please contact the Author";
            settingsfileexists = "Good news! File $Global:ScriptPath\pdfsettings.json already exists!";
			newsettingsfile =  "You are good to go! A new settings file $Global:ScriptPath\pdfsettings.json has been created!";          
			settingsfilecorrupt =  "The settings file pdfsettings.json seems to be corrupt. Please delete the file and restart";
			selectfileerror = 'You didn''t choose a file and clicked Cancel! Would you like to try again or exit?';
			selectfileerror2 = 'Select a location';
			qpdflocationerror = 'We didnt find QPDF. Would you like to select it manually? Otherwise please redeploy pdfTool!';
			qpdflocationerror2 = 'Select a qpdf location';		
            Noqpdfpathset ="Action Execution: Oops! Cant find the qpdf path!!  On the settings tab, please select the folder with QPDF files (../bin).";	
			fieldvaluemissing = 'You have not provided enough information to execute this action.  Please check all fields to make sure you add relevant values. Check console for details.';
			fieldvaluemissing2 = 'Task options not complete!';
			selectfoldererror = "You didn't choose a folder and clicked Cancel! Would you like to try again or exit?";
			file1exists = "Good news! The file for extracting pages is present and correct!";
			file2exists = "Good news! The file for copying pages is present and correct!";	
			filemissing = "Oh dear! The file 1 selection can no longer be found!  Please choose another file.";		
			file1notselected = "Oh dear! The file 1 selection has not been made!";				
			file2notselected = "Oh dear! The file 2 selection has not been made!";	
			illegalpageparams = "Oh dear! The current page selection seems to include characters or options which are not supported.  Please remove these and retry!";						
			pageselectiontoohigh = "Oh dear! Your page selection includes a range or page number larger than the source file! Please remove these range options.!";									
			pageselectionMissing = "Oh dear! The page selection has not been made!";
			pageselectionpresent = "Good news! The pages selection criteria is present. Proceeding to check it is valid...!";
			pageselectionvalid = "Good news! The pages selection criteria is valid!";
			processstartup = 'Process checks starting...';
			pageselectionAll = 'All pages selected!';
			pageinsertnumbermissing	= 'Oh dear! Please add a page number for the insertion.  Make sure its a number!';
			pageinsertnumbertoobig	= 'Oh dear! Please add a page number for the insertion location which isnt larger that the target file size!';
			file1pagenoillegal = "Please add a page number (less than the file 1 filesize and larger than 0 or 1) as to where to insert the copied pages!";
			pageselectiontolarge = "In your page range selections, you have selected a page number larger than the file size.  Please fix this before submitting!";
            extracttosinglefiles = "Extracting pages to a new file and creating a reduced version of the original with the extracted pages removed...";
            extracttonew = "Extracting pages to a new file...";
            prepending = "Prepending pages from file 2 page to file 1...";
            appending = "Appending pages from file 2 page to file 1...";
            extractandinsert = "Extracting file 2 page selections and inserting into file 1...";
			setupqpdfpathwarning = "After install, QPDF file location is selected automatically. Please check that QPDF is in this folder and it is the path shown points to the '.../Apps/qpdf-11.n.n-msvc64/bin' folder!";
			jobcompleted = "Processing has completed!";
			jobfailed = "Operation Failed! See console output.";
			jobwarning = "One operation finished with a warning. NOTE: The job will most likely finish ok but please check file for completeness after all jobs complete.";			
			mergefileexists = "Good news! The merge file is present and correct!";	
			mergefileorderproblem = "Please rearrange the file merge order so you have no warning error message!";	
            mergefolderselectionfault = "The folder from which to merge files cannot be the same as the default output folder! please re-select";
            multimergestats = "Getting stats for files in ";
            buildmerge = "Building merge order instruction for the selected files...";
			#mergefilemissing = "Oh dear! The merge file can no longer be found!  Please choose another file.";		
            nomergefiles = 'Oh dear! You appear to have selected only one file or less to merge.  Please make at least two selections!';
			mergefolderselected = "Good news! You have selected a folder to get the merge files from!";	
            mergefoldermissing = "You have not selected a folder to get the merge files from!  Please select a folder!";	
            toomanymergefiles = "There are more than 150 files selected to merge.  This operation may fail depending on folder structure. Please reduce the number of files per operation.";
			rotatefileexists = "Good news! The rotate file is present and correct!";				
			#rotatefilemissing = "Oh dear! The target file for rotating pages can no longer be found!  Please choose another file.";					
			rotatefilenotselected = "Oh dear! The target file selection has not been made!";				
			rotatepageselectionmissing	= "Oh dear! Please select the pages to rotate!";
            rotateanglemissing = "Please choose page rotation angle!";
			overlayfileexists = "Good news! The merge file is present and correct!";				
			#overlayfilemissing = "Oh dear! The target file for rotating pages can no longer be found!  Please choose another file.";				
			overlayfilenotselected = "Oh dear! The target file selection has not been made!";				
			overlaypageselectionmissing	= 'Oh dear! Please select the pages to rotate!';
            watermarkoptionmissing = "Please select one option from both Overlay/Underlay and a watermark type!"
            filepathtamperedwith = 'Oh dear! The file or folder path no longer points to a proper file or folder. It will be cleared. So please select again.';
            multifilefolderempty = "Please select the input folder with all the PDF files (supports subdirectories)";
            multifilefolderok = "The input folder with all the PDF files (supports subdirectories) is present!";
            multifilefolderoutputempty = "You are not overwriting the process files. Please select the output folder with all the PDF files and subdirectories";
            multifilefolderoutputok = "The processed files and folders output destination folder is also ok!";
            multifilerenameselected = "You have opted to rename the original files";
            multifilerenametextempty = "Please enter your suffix or prefix text!";
            multifileinsertfileok = "You have successfully selected a file for inserting pages!";
            multifileinsertfileempty = "Please select a file to pull pages from!";
            multifileafterpagenoempty = "You selected to insert before or after a specific page but have not inidicated which page!";
            multifilerenameixempty = "You selected to rename files but not indicated if its a suffix or prefix.  Please select one of these!";
            attachmentfolderok = "The folder with all the attachment PDF files is present!";
            attachmentfolderempty = "Please select the input folder with all the attachment PDF files";
			attachmentfileok = "The file to add the PDF attachments to is present!";
			attachmentfileempty = "The file to add the PDF attachments to is not yet selected!  Please choose a target file.";
		};
		
		Dutch = @{
			1 = 'Message 1';
			2 = 'Message 2';
			3 = 'Message 3';
		};		
		French = @{
			1 = 'Message 1';
			2 = 'Message 2';
			3 = 'Message 3';
		};
		German = @{
			1 = 'Message 1';
			2 = 'Message 2';
			3 = 'Message 3';
		};
	}	
}
Function ShowMessagePopup ($cMessage, $iconNo) {
#Message Icons
$MessageIcons = @{
    lightbulb = @{
        width = 24
        height = 24
        data = "M14,20C14,21.1 13.1,22 12,22H11C9.9,22 9,21.1 9,20H10C10,20.55 10.45,21 11,21H12C12.55,21 13,20.55 13,20H14M15,17C15,18.1 14.1,19 13,19H10C8.9,19 8,18.1 8,17V15C6.2,13.82 5,11.8 5,9.5C5,5.91 7.91,3 11.5,3C15.09,3 18,5.91 18,9.5C18,11.8 16.8,13.82 15,15V17M9,17C9,17.55 9.45,18 10,18H13C13.55,18 14,17.55 14,17V14.4C15.78,13.5 17,11.64 17,9.5C17,6.46 14.54,4 11.5,4C8.46,4 6,6.46 6,9.5C6,11.64 7.22,13.5 9,14.4V17M8.13,10.12L10.5,7.75L12.5,9.75L14.25,8L14.96,8.71L12.5,11.16L10.5,9.16L8.84,10.83L8.13,10.12Z"
        title = "Information Only"
        colour = "Green"
        }
     flash = @{
        width = 24
        height = 24
        data = "M16,3L12.5,10H16L10,22.03V14H7V3H16M10.89,11L14.38,4H8V13H11V17.79L14.38,11H10.89Z"
        title = "Important!"
        colour = "Purple"
        }
     alert = @{
        width = 24
        height = 24
        data = "M11.5,3C16.75,3 21,7.25 21,12.5C21,17.75 16.75,22 11.5,22C6.25,22 2,17.75 2,12.5C2,7.25 6.25,3 11.5,3M11.5,4C6.81,4 3,7.81 3,12.5C3,17.19 6.81,21 11.5,21C16.19,21 20,17.19 20,12.5C20,7.81 16.19,4 11.5,4M11,17V15H12V17H11M11,13V8H12V13H11Z"
        title = "Warning!"
        colour = "Orange"
        }
     error = @{
        width = 24
        height = 24
        data = "M1,21L11.5,2.81L22,21H1M20.27,20L11.5,4.81L2.73,20H20.27M11,14V10H12V14H11M11,16H12V18H11V16Z"
        title = "Error!"
        colour = "Red"
        }
     addfolder = @{
        width = 24
        height = 24
        data = "M5,5H9L12,8H18C19.66,8 21,9.34 21,11V17C21,18.66 19.66,20 18,20H5C3.34,20 2,18.66 2,17V8C2,6.34 3.34,5 5,5M5,6C3.9,6 3,6.9 3,8V17C3,18.1 3.9,19 5,19H18C19.1,19 20,18.1 20,17V11C20,9.9 19.1,9 18,9H11.59L8.59,6H5M7,17V15H5V14H7V12H8V14H10V15H8V17H7Z"
        title = "Warning!"
        colour = "Blue"
        }
     addfile = @{
        width = 24
        height = 24
        data = "M14,11C12.34,11 11,9.66 11,8V4H7C5.9,4 5,4.9 5,6V19C5,20.1 5.9,21 7,21H16C17.1,21 18,20.1 18,19V11H14M12,8C12,9.1 12.9,10 14,10H17.59L12,4.41V8M7,3H12L19,10V19C19,20.66 17.66,22 16,22H7C5.34,22 4,20.66 4,19V6C4,4.34 5.34,3 7,3M9,19V17H7V16H9V14H10V16H12V17H10V19H9Z"
        title = "Added"
        colour = "Blue"
        }
     completed = @{
        width = 24
        height = 24
        data = "M18.9,8.1L9,18L4.05,13.05L4.76,12.34L9,16.59L18.19,7.39L18.9,8.1Z"
        title = "Update"
        colour = "Blue"
        }
     note = @{
        width = 24
        height = 24
        data = "M16,12C14.34,12 13,10.66 13,9V5H5C3.9,5 3,5.9 3,7V18C3,19.1 3.9,20 5,20H18C19.1,20 20,19.1 20,18V12H16M14,9C14,10.1 14.9,11 16,11H19.59L14,5.41V9M5,4H14L21,11V18C21,19.66 19.66,21 18,21H5C3.34,21 2,19.66 2,18V7C2,5.34 3.34,4 5,4M5,8H11V9H5V8M5,12H11V13H5V12M5,16H18V17H5V16Z"
        title = "Please note"
        colour = "Blue"
        }
}

#$paperclip = "M17,7V17.5C17,20.54 14.54,23 11.5,23C8.46,23 6,20.54 6,17.5V6C6,3.79 7.79,2 10,2C12.21,2 14,3.79 14,6V16.5C14,17.88 12.88,19 11.5,19C10.12,19 9,17.88 9,16.5V7H10V16.5C10,17.33 10.67,18 11.5,18C12.33,18 13,17.33 13,16.5V7.15L13,7V6C13,4.34 11.66,3 10,3C8.34,3 7,4.34 7,6V16.44L7,17.5C7,20 9,22 11.5,22C14,22 16,20 16,17.5V7H17Z"
#$messageprocessing = "M3,20.59L6.59,17H18C19.1,17 20,16.1 20,15V6C20,4.9 19.1,4 18,4H5C3.9,4 3,4.9 3,6V20.59M3,22H2V6C2,4.34 3.34,3 5,3H18C19.66,3 21,4.34 21,6V15C21,16.66 19.66,18 18,18H7L3,22M6.5,9C7.33,9 8,9.67 8,10.5C8,11.33 7.33,12 6.5,12C5.67,12 5,11.33 5,10.5C5,9.67 5.67,9 6.5,9M6.5,10C6.22,10 6,10.22 6,10.5C6,10.78 6.22,11 6.5,11C6.78,11 7,10.78 7,10.5C7,10.22 6.78,10 6.5,10M11.5,9C12.33,9 13,9.67 13,10.5C13,11.33 12.33,12 11.5,12C10.67,12 10,11.33 10,10.5C10,9.67 10.67,9 11.5,9M11.5,10C11.22,10 11,10.22 11,10.5C11,10.78 11.22,11 11.5,11C11.78,11 12,10.78 12,10.5C12,10.22 11.78,10 11.5,10M16.5,9C17.33,9 18,9.67 18,10.5C18,11.33 17.33,12 16.5,12C15.67,12 15,11.33 15,10.5C15,9.67 15.67,9 16.5,9M16.5,10C16.22,10 16,10.22 16,10.5C16,10.78 16.22,11 16.5,11C16.78,11 17,10.78 17,10.5C17,10.22 16.78,10 16.5,10Z"
#$clouddownload = "M5.5,20C2.46,20 0,17.54 0,14.5C0,11.46 2.46,9 5.5,9C6.5,6.65 8.8,5 11.5,5C14.93,5 17.74,7.66 18,11.03L18.5,11C21,11 23,13 23,15.5C23,18 21,20 18.5,20H5.5M5.5,10C3,10 1,12 1,14.5C1,17 3,19 5.5,19H18.5C20.43,19 22,17.43 22,15.5C22,13.57 20.43,12 18.5,12C17.94,12 17.4,12.13 16.93,12.37L17,11.5C17,8.46 14.54,6 11.5,6C8.96,6 6.83,7.72 6.19,10.05L5.5,10M12,10V15.25L14.25,13L15,13.66L11.5,17.16L8,13.66L8.75,13L11,15.25V10H12Z"

<#
    # for the next ine see here: https://powerintheshell.com/2015/10/21/psgui-powershell-raiseevent/
    $WPFmultifileinsert.RaiseEvent((New-Object -TypeName System.Windows.RoutedEventArgs -ArgumentList $([System.Windows.Controls.Button]::ClickEvent, $CheckedMultiFileEventHandler)))
#>
    switch ( $iconNo )
    {
        0 {$MessageIconToShow = $MessageIcons.lightbulb} #info only
        1 {$MessageIconToShow = $MessageIcons.flash} # bit more urgent
        2 {$MessageIconToShow = $MessageIcons.alert} # must read!
        3 {$MessageIconToShow = $MessageIcons.error} # critical
        4 {$MessageIconToShow = $MessageIcons.note} # something to note
        5 {$MessageIconToShow = $MessageIcons.completed} # Job finished
    }

    $whichgrid = "WPFpopupmessage"

    $WPFMessageicon.Data = $MessageIconToShow.data
    $WPFMessageicon.width = $MessageIconToShow.width
    $WPFMessageicon.height = $MessageIconToShow.height
    $WPFMessageicon.Fill = $MessageIconToShow.colour
    $WPFMessageTitle.Text = $MessageIconToShow.title
    $WPFMessageArea.Text = $cMessage

    # Keep track in the visible log of messages - they can copy this if a problem occurs.
    updateStatus "statustext_log" "$($MessageIconToShow.title): $cMessage" -Append

    (get-variable "$whichgrid" -valueOnly).IsOpen = $true
}
Function ShowMessage ($cMessage, $iconNo) {

<#
Message Icons
16 = Icon Hand
32 = Icon Question Mark
48 = Icon Exclamation Point
64 = Icon Asterisk
#>
    switch ( $iconNo )
    {
        0 {[System.Windows.Forms.MessageBox]::Show($cMessage, "Note", 0, [System.Windows.Forms.MessageBoxIcon]::None)}
        16 {[System.Windows.Forms.MessageBox]::Show($cMessage, "Error", 0, [System.Windows.Forms.MessageBoxIcon]::Error)}
        32 {[System.Windows.Forms.MessageBox]::Show($cMessage, "Question", 0, [System.Windows.Forms.MessageBoxIcon]::Question)}
        48 {[System.Windows.Forms.MessageBox]::Show($cMessage, "Warning", 0, [System.Windows.Forms.MessageBoxIcon]::Exclamation)}
        64 {[System.Windows.Forms.MessageBox]::Show($cMessage, "Information", 0, [System.Windows.Forms.MessageBoxIcon]::Information)}
    }
}
Function UpdateStatus  {
  param(
    [parameter(Mandatory=$true)] [string]$StatusFieldName,
    [parameter(Mandatory=$true)] [string]$StatusFieldText,
    [switch]$Append
  )
        If ($PSBoundParameters['AppendContent']) {
            $WPFStatustext_log.AppendText($StatusFieldText)
        } Else {
            $WPFStatustext_log.Text = $StatusFieldText
        }

} 
Function GetfileFolder {
  param(
    [Switch]$IsFolder,
    [Switch]$IsMulti
  )
  $outmode = "single"
  switch ($IsFolder) {
      $true { return get-Folder -initialDirectory $Global:Source_path -message "Please choose the multi-file folder" }
      $false {
        if($Global:FileSelectionMethod) {
	        return File $Global:Source_path
        } else {
            if($IsMulti) {
                $x = @()
                $x = Get-ChildItem "$Global:Source_path" -Filter "*.pdf" -recurse | select mode, name, lastwritetime, length, @{Name = 'Folder path'; Expression = {($_.fullname)}} | Out-GridView -Title "List of all PDF files - Please select one file..." -OutputMode multiple
                return $x
            } else {
                $x = Get-ChildItem "$Global:Source_path" -Filter "*.pdf" -recurse | select mode, name, lastwritetime, length, @{Name = 'Folder path'; Expression = {($_.fullname)}} | Out-GridView -Title "List of all PDF files - Please select one file..." -OutputMode single
                return $x.'Folder path'
            }
        }
      }
  }
}
 [System.Windows.RoutedEventHandler]$Script:viewfile = {
    param ($sender,$e)
    $viewwhichfile = ($sender.name).substring(5)
    $x = get-variable "selected_$viewwhichfile" -valueOnly
	if(assertpath($x)) {
		    Invoke-Item $x
	    } else {
		    showmessagepopup $Global:WarningMessages.$Global:language.filemissing 3
	    }
}
 [System.Windows.RoutedEventHandler]$Script:tabback = {
    param ($sender,$e)
    $WPFMaintabs.SelectedIndex = $Global:tab;
}
 [System.Windows.RoutedEventHandler]$Script:gotolink = {
    param ($sender,$e)
   try
   {
    switch ($sender.name) {
    "helpqpdfdocs" {[system.Diagnostics.Process]::start("https://qpdf.readthedocs.io/en/stable/")}
    "helpapachelicence" {[system.Diagnostics.Process]::start("http://www.apache.org/licenses/LICENSE-2.0")}
    "helpfeedback" {[system.Diagnostics.Process]::start("https://forms.microsoft.com/e/EcjWGYu3MV")}   
    "helpfeedback_bar" {[system.Diagnostics.Process]::start("https://forms.microsoft.com/e/EcjWGYu3MV")}   
    }
   }
   catch
   {
     ShowMessagepopup $Global:WarningMessages.$Global:language.gotolinknotworking 1
   }
}

#----------------------  Core Functions
Function FileDetails {
    [CmdletBinding()]
    Param(
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true)]$fileid,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)]$filepath,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][int]$sizeboxnumber,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][int]$filesize,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)]$basename,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][int]$attachments,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][int]$warningnumber,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][Switch]$update,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][Switch]$clean,
        [Parameter(Mandatory=$false, ValueFromPipeline=$true)][Switch]$Isfolder
    )  
    begin
    {
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $filepath -Force | out-null
        #Start-Sleep 100
        $newitem = !($Global:FileDetails.ContainsKey($fileid))
        $fileexists = ($filepath.length -gt 0) -and (assertpath($filepath))
        $filename = $null
    }
    process
    {
        if($fileexists -and !$IsFolder){ 
            $filename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename
        }
    }
    end {
	    if($newitem) {
            $Global:FileDetails.add($fileid, [PsCustomObject]@{filepath = "";boxnumber = "";filesize = "";basename = "";attachments = "";warningnumber=""})
            if($PSBoundParameters.ContainsKey('sizeboxnumber')) {$Global:FileDetails[$fileid].boxnumber = $sizeboxnumber}
            if($PSBoundParameters.ContainsKey('warningnumber')) {$Global:FileDetails[$fileid].warningnumber = $warningnumber}
        }
	    if($update) {
            if($PSBoundParameters.ContainsKey('filepath')) {
                $Global:FileDetails[$fileid].filepath = $filepath
                if(!$IsFolder) {$Global:FileDetails[$fileid].basename = $filename}
            }
            if($PSBoundParameters.ContainsKey('sizeboxnumber')) {$Global:FileDetails[$fileid].boxnumber = $sizeboxnumber}
            if($PSBoundParameters.ContainsKey('filesize')) {$Global:FileDetails[$fileid].filesize = $filesize}
            if($PSBoundParameters.ContainsKey('attachments')) {$Global:FileDetails[$fileid].attachments = $attachments}
            if($PSBoundParameters.ContainsKey('warningnumber')) {$Global:FileDetails[$fileid].warningnumber = $warningnumber}
        }
        if($clean) {
			$filename = ''
            $filepath = ''
            $filesize = 0
            $attachments = 0
            switch ($fileid) {
                'qpdf_path' {$wpfqpdf_path.text = '';$Global:Qpdf_Path = $null} 
                'source_path' {$wpfsource_path.text = '';$Global:Source_path = $null} 
                'output_path' {$wpfoutput_path.text = '';$Global:Output_path = $null} 
                'insert_sourcefile1' {$wpfinsert_sourcefile1.text = '';$wpfinsert_sourcefile1size.text = '0';$wpfmaxnumbersextract.text = '0';$wpfmaxnumberscopyto.text = '0';$Global:selected_insert_sourcefile1 = $null;$wpfextractedfilename.text = ''}
                'insert_sourcefile2' {$wpfinsert_sourcefile2.text = '';$wpfmaxnumberscopy.text = '0';$Global:selected_insert_sourcefile2 = $null;$wpfextractedfilename.text = ''}
                'mergefile1' {$wpfmergefile1.text = '';$wpfmergefile1size.text = '0';$Global:selected_mergefile1 = $null}
                'mergefile2' {$wpfmergefile2.text = '';$wpfmergefile2size.text = '0';$Global:selected_mergefile2 = $null}
                'mergefile3' {$wpfmergefile3.text = '';$wpfmergefile3size.text = '0';$Global:selected_mergefile3 = $null}
                'mergefile4' {$wpfmergefile4.text = '';$wpfmergefile4size.text = '0';$Global:selected_mergefile4 = $null}
                'mergefile5' {$wpfmergefile5.text = '';$wpfmergefile5size.text = '0';$Global:selected_mergefile5 = $null}
                'rotatefilepath' {$wpfrotatefilepath.text = '';$wpfrotatefilesize.text = '0';$Global:selected_rotatefilepath = $null}
                'Overlayfilepath' {$wpfOverlayfilepath.text = '';$wpfoverlayfilesize.text = '0';$Global:selected_Overlayfilepath = $null}
                'multifilefolderpath' {$wpfmultifilefolderpath.text = '';$Global:Multifilefolderpath = $null}
                'multifilefolderoutputpath' {$wpfmultifilefolderoutputpath.text = '';$Global:multifilefolderoutputpath = $null}
                'MultiInsertsourcefile' {$wpfMultiInsertsourcefile.text = '';$Global:selected_MultiInsertsourcefile = $null}
                'multimergefolderpath' {$wpfmultimergefolderpath.text = '';$Global:multimergefolderpath = $null}
                'attachmentfile' {$wpfattachmentfile.text = '';$Global:selected_attachmentfile = $null}          
            }
            HideFilePathwarning $fileid
            $oldboxnumber = $Global:FileDetails[$fileid].boxnumber
            $oldwarningnumber = $Global:FileDetails[$fileid].boxnumber
            $Global:FileDetails.Remove($fileid)
            Filedetails -fileid $fileid -sizeboxnumber $oldboxnumber -warningnumber $oldwarningnumber
        }
        try {
            if (test-path "$PSScriptRoot\filenametmp.txt") {
                Remove-Item -Path "$PSScriptRoot\filenametmp.txt" 
            }
        } catch {
           # updateStatus "statustext_log" "Startup Cleanup: NOTE: Nice! filenametmp.txt file has apparently already been removed."	
        }

    }
}
Function Get-Folder($initialDirectory="",$message="") {
    [System.Reflection.Assembly]::LoadWithPartialName("System.windows.forms")|Out-Null

    $initialDirectory = [environment]::getfolderpath("mydocuments")
    $foldername = New-Object System.Windows.Forms.FolderBrowserDialog
    $foldername.Description = $message
    # $foldername.rootfolder = $initialDirectory
    $foldername.SelectedPath = $initialDirectory
    $foldername.ShowNewFolderButton = $false

    if($foldername.ShowDialog() -eq "OK")
    {
        $folder += $foldername.SelectedPath
    }
    $foldername.Dispose()	
    return $folder
}
Function Get-File($initialDirectory,$message) {
    # Resources
    $Choosefile.title = [System.String]$message
    if($initialDirectory) {
        $ChooseFile.initialdirectory = $initialDirectory
    }
    $ChooseFile.Multiselect = $False
	$Choosefile.filter = "All pdf files (*.PDF)| *.PDF"
    if($ChooseFile.ShowDialog() -eq "OK") {
        $file += $ChooseFile.FileName
    } else {
        $file = ""
    }
    return $file
}
Function SetWindowState {
param (
    [Parameter()]
    [ValidateSet('FORCEMINIMIZE', 'HIDE', 'MAXIMIZE', 'MINIMIZE', 'RESTORE', 'SHOW', 'SHOWDEFAULT', 'SHOWMAXIMIZED', 'SHOWMINIMIZED', 'SHOWMINNOACTIVE', 'SHOWNA', 'SHOWNOACTIVATE', 'SHOWNORMAL')]
    $Style = 'SHOW',
    
    [Parameter()]
    $MainWindowHandle = (Get-Process -Id $PID).MainWindowHandle
)

$WindowStates = @{
    HIDE = 0
    SHOWNORMAL = 1
    SHOWMINIMIZED = 2
    SHOWMAXIMIZED = 3
    MAXIMIZE = 3
    SHOWNOACTIVATE = 4
    SHOW = 5
    MINIMIZE = 6
    SHOWMINNOACTIVE = 7
    SHOWNA = 8
    RESTORE = 9
    SHOWDEFAULT = 10
    FORCEMINIMIZE = 11
}

$Win32ShowWindowAsync = Add-Type -Name "Win32ShowWindowAsync" -Namespace Win32Functions -PassThru -MemberDefinition @"
[DllImport("user32.dll")] 
public static extern bool ShowWindowAsync(IntPtr hWnd, int nCmdShow);
"@

$Win32ShowWindowAsync::ShowWindowAsync($MainWindowHandle, $WindowStates[$Style]) | Out-Null
}
Function pagesinfo ($whichfile, $attachments) {

	if($Global:Qpdf_Path.length -eq 0) {
        updateStatus "statustext_log" "ERROR: Oops! Cant find the qpdf path!!  On the settings tab, please select the folder with QPDF files (../bin)." -Append
		ShowMessagePopup $Global:WarningMessages.$Global:language.Noqpdfpathset 3
        $Global:FileDetails[$whichfile].filepath = ""
        FileDetails -fileid $whichfile -clean
		#$wshell = New-Object -ComObject Wscript.Shell
		#$wshell.Popup("On the settings tab, please select the folder with QPDF files (../bin).",0,"Note!",0x1 + 4096)	
        return $false
    }
    $getpages = "` --show-npages"
    $getattachments = "` --list-attachments"
    $output = $null

	if($Global:FileDetails[$whichfile].filepath -gt '') {
		$workablefilepath = ($Global:FileDetails[$whichfile].filepath).replace(' ','` ')
		$workablefilepath = $workablefilepath.replace('&','`&')
		$workablefilepath = $workablefilepath.replace(',','`,')
		$workablefilepath = $workablefilepath.replace(';','`;')
		$workablefilepath = $workablefilepath.replace('''','`''')
		$workableqpdfpath = ($Global:Qpdf_Path + "\qpdf.exe").replace(' ','` ')		
        $i = 0
        if($attachments) {
            $cmdline = $workableqpdfpath + "` " + $workablefilepath + $getattachments
		    do {
		        $output = invoke-expression($cmdline)
                $i = $i+1 
		        start-Sleep -m 20                        #possibly we dont need this...
		    } until (($output.length -gt 0) -or ($i -gt 10))
            if($output.Contains("no embedded files")) {
                $outputcount = 0
            } else {
                $Global:attachmentkeys = [System.Collections.Generic.List[string]]::new()
                $output | foreach-object {
                    $key = $PSitem.substring(0,$PSitem.IndexOf(".pdf")+4)
                    $global:attachmentkeys.add($key)
                }
                $outputcount = $output.count
                # store attachment keys for later processing if extraction selected
                $AttachmentFiles = $global:attachmentkeys | Select-Object -Property @{Name='AttachmentName';Expression={$_}}

                if($outputcount -eq 1) {
                    $addattachment = $AttachmentFiles.AttachmentName
                    $WPFAttachmentListView.items.Add([pscustomobject]@{'AttachmentName'=$addattachment})
                } else {
                    $WPFAttachmentListView.ItemsSource = $AttachmentFiles
                }
            }
            FileDetails -fileid $whichfile -attachments $outputcount -update
			$WPFCurrentattachments.text = $outputcount	
        } else {
            $cmdline = $workableqpdfpath + "` " + $workablefilepath + $getpages
		    do {
			    $output = invoke-expression($cmdline)
                $i = $i+1 
		        start-Sleep -m 20 
		    } until (($output.length -gt 0) -or ($i -gt 10))
			FileDetails -fileid $whichfile -filesize $output -update
			$Global:FileSizeTextboxes[$Global:FileDetails[$whichfile].boxnumber].text = $output	
        }
        return $true
	} else {
        return $false
    }

}
Function multifilepagesinfo ($whichfile) {

	if($whichfile.length -gt 0) {
		$workablefilepath = $whichfile.replace(' ','` ')
		$workablefilepath = $workablefilepath.replace('&','`&')
		$workableqpdfpath = ($Global:Qpdf_Path + "\qpdf.exe").replace(' ','` ')		
		do {
			# $cmdline = $Global:Qpdf_Path + "\qpdf.exe`' "
			$cmdline = $workableqpdfpath + "` " + $workablefilepath + "` --show-npages"
			$output = invoke-expression($cmdline) #cmd /c qpdf.exe main.pdf --show-npages | $null
			start-Sleep -m 20
		} until ($output.length -gt 0)
        return $output
	}
}
function Invertnumbers {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Range of numbers in array.')]
        [int[]]$series,
        [Parameter(Position=1, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='File Size.')]
        [int]$filesize
    )
    begin {
        $numberseries = @()
    }
    process {
        $numberseries += $series
        $filesize = $filesize + 1 # see below...
    }
    end {
        # Put the numbers in ascending order and unique just in case
        $numberseries += $filesize # added to make sure we gather up the remaining pages after the last range if selection is less than file length.
        $numberseries = @($numberseries | Sort | Select -Unique) | Sort-Object -Property {[int]$_ } # Make sure they are numbers and ordered...
        $maximum = ($numberseries | measure -maximum).Maximum
        $index = 0
        $finish = $numberseries.Length
        $invertedlist = @() # New-Object psCustomobject # -Property @{}

        #$j = 0
        #$i = 0
        #$startingpoint = 0

        Do { #loop through numberseries which is in ascending order
            # so the numberseries value we are looking at is greater than our current target number
            # so add all prior numbers to the inverted list
                if($index -eq 0) {
                    $startingpoint = 1
                    $j = 1
                } else {
                    $startingpoint = $numberseries[$index-1]
                    $j = $startingpoint + 1
                }
                # loop through the items upto the number maximum, we dont loop if the current number is logically the next in numeric sequence to the last one captured
                for($i=$startingpoint; $i -le $maximum -and $numberseries[$index] -ne $j;  $i++)  { 
                    if($numberseries[$index] -gt $i) { # if each number is equal to the current number then 
                        #$j = $startingpoint
                        do {
                            $invertedlist += $j        # add all numbers up to that point as invert list
                            $j++
                        } until ($j -ge $numberseries[$index])                       
                        break                 # exit loop
                    }
                }
            $index++
        } until ($index -ge $finish)
        return $invertedlist -join ','
    }
}
Function FinaliseRangeSelectionStrings {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Range of numbers in array.')]
        [string]$ranges,
        [Parameter(Position=1, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='File Size.')]
        [int]$filesize,
        [Parameter(Position=2, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Property names')]
        [array]$Names	
    )
    begin {
        $elements = @()
        $elementsR = @()
        $filelength = $filesize
		$whatfile = $fileid
    }
    process {
        $rangearray = ($ranges.Split(",")).ToLower().replace(' ' , '').replace('z' , $filelength)  # remove spaces, and z's
    }
    end {
        if($global:debug) {
            write-host "FinaliseRangeStrings"
        }
        #
        # [1] Gather and convert the ranges into a consolidated set of numbers and ranges
        #
        # [1a] Establish out what range types we have
        $Global:outcome = check_pagerangetypes $rangearray

        # [1b] Replace the ranges where specified using "r"
        if($Global:outcome.R[0]) {
            forEach ($r in $Global:outcome.R[1..$Global:outcome.R.length]) {
                $parts = $r.Split("-")
                if($Parts.Count -lt 2) { #only a single r which might be a problem (non-standard anyway)
                    $sumofparts = ($filelength - [int]$parts[0].Replace('r','')).ToString()
                    $elements += $sumofparts # add the single number to our numbers array
                } else {
                    $sumofparts = ($filelength - [int]$parts[0].Replace('r','')).ToString()
                    $sumofparts2 = ($filelength - [int]$parts[1].Replace('r','')).ToString()
                    $Global:outcome[0].RangeReversed = $true;
                    $Global:outcome[1].RangeReversed += $sumofparts, $sumofparts2 -join '-' # add the range to our ranged group array
                }
            }
        }

        # [1c] We need to check if any of the ranges have been entered large-small instead of small-large
        $autofix = $false
        if($Global:outcome.Ranged[0]) { 
            $i = 0
            forEach ($range in $Global:outcome.Ranged[1..$Global:outcome.Ranged.length]) {
                [int] $fromB, [int] $toB = $range -split '-'; 
                if($fromB -gt $toB) {
                    if($autofix) {
                        $Global:outcome[1].Ranged[$i]  = $toB, $fromB -join '-'
                    } else {
                        #write-host "One or more of your ranges is specified in reverse (i.e. higher number -to- lower number).  Please fix this."
                        #exit
                        $Global:outcome[0].RangeReversed = $true;
                        $Global:outcome[1].RangeReversed += $fromB, $toB -join '-'
                        $Global:outcome[1].Ranged.Remove($range) | out-null
                    }
                }
                $i++
            }    
            # We check if Ranged is now empty and set $Global:outcome.Ranged[0] accordingly to false
            $checkRangedArray = $Global:outcome.Ranged[1].Where({ $null -ne $_ })
            #write-host $checkRangedArray.count
            if($checkRangedArray.count -eq 0) {
                $Global:outcome[0].Ranged = $false
            }
        }
        #
        # [2] Now convert the ranges into specific string of selected numbers
        #
        # Add the single page selections
        if($Global:outcome.Single[0]) { $elements += $Global:outcome.Single[1..$Global:outcome.Single.length] }
        # Convert and add the ordered range selections
        if($Global:outcome.Ranged[0]) { 
            forEach ($range in $Global:outcome.Ranged[1..$Global:outcome.Ranged.length]) {
                [int] $fromB, [int] $toB = $range -split '-'; $numbers = $fromB..$toB
                $elements += $numbers
            } 
            $elements = @($elements | Sort | Select -Unique) | Sort-Object -Property {[int]$_ } # Sort {[int]($_.numerical)} -ascending  
        }

        # Convert and add the ordered range selections
        if($Global:outcome.RangeReversed[0]) { 
          forEach ($range in $Global:outcome.RangeReversed[1..$Global:outcome.RangeReversed.length]) {
            [int] $toB, [int] $fromB = $range -split '-'; $numbers = $toB..$fromB
            $elementsR += $numbers
          } 
          $elementsR = @($elementsR | Select -Unique) | Sort-Object -Descending -Property {[int]$_ } # Sort {[int]($_.numerical)} -ascending  
        }

		# Check the page selections do not exceed the file page length
		#$maximum = ($elements | measure -maximum).Maximum
#		if (($elements | measure -maximum).Maximum -gt $filelength) {
#		    Write-host $Global:WarningMessages.$Global:language.pageselectiontoohigh -f Yellow	# pageselectiontoohigh			
#		    FieldValueMissing	
#			return
#		}

        #write-host 'Original range selection = ' $ranges
        $allnumbers = $elements + $elementsR
        $result = invertnumbers $allnumbers $filelength
        $array = $result.Split(",")

        if($Global:outcome.Ranged[0]) { $inputstring = (convertbacktoranges $elements) -join ',' }
		if($Global:outcome.RangeReversed[0]) { $inputstringR = (convertbacktoranges $elementsR) -join ',' }
        $removestring = (convertbacktoranges $array) -join ','

        if($global:debug) {
            write-host "FinaliseRangeStrings step 2"
        }

        # We need to reverse the pairings here.  they come back from this function ordered.!  <things to do!>
		if($Global:outcome.RangeReversed[0]) { 
            $rangesnow = {$inputstringR.split(',')}.Invoke()
            $actualreversedranges = {}.Invoke()
            forEach ($range in $rangesnow) {
                $fromB, $toB = $range -split '-'
                $reversed = $toB, $fromB -join '-'
                $actualreversedranges.add($reversed)
            }
            $reversestring = $actualreversedranges -join ','
			$addcomma = ""
			if($inputstring.length -gt 0) {
				$addcomma = ","
			}
            $extractstring = $inputstringR + $addcomma + $reversestring
		} else {
			$extractstring = $elements
		}

        $Global:rangeStrings | Add-Member -MemberType NoteProperty -Name $names[0] -Value $extractstring
        $Global:rangeStrings | Add-Member -MemberType NoteProperty -Name $names[1] -Value $removestring

        if($global:debug) {
            write-host "FinaliseRangeStrings step 3"
        }
#        write-host 'The pages to extract = ' $extractstring
#        write-host 'The pages left after removing them = '  $removestring
    }
}
Function convertBackToRanges {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Range of numbers in array.')]
        [int[]]$series
    )
    begin {
        $numberseries = @()
    }
    process {
        $numberseries += $series
        $array = @($numberseries | Sort | Select -Unique) | Sort-Object -Property {[int]$_ } # Make sure they are numbers and ordered...
    }
    end {
        if($global:debug) {
            write-host "convertBackToRanges"
        }
        $ranges = @{ }
        for ($i = 0; $i -lt $array.Length; $i++) {
            $key = $i - $array[$i]
            if (-not ($ranges.ContainsKey($key))) {
                $ranges[$key] = @()
            }
            $ranges[$key] += $array[$i]
        }
        $sequences = @()
        $ranges.GetEnumerator() | Sort-Object -Property Key -Descending | ForEach-Object {
            $sequence = $_.Value
            $start = $sequence[0]

            if ($sequence.Length -gt 1) {
                $end = $sequence[-1]
                $sequences += "$start-$end"
            }
            else {
                $sequences += $start
            }
        }
        return $sequences
    }
}
Function check_pagerangetypes {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Range of numbers and ranges in a string.')]
        [string[]]$rangestring
    )
    begin {
        $Names = [PSCustomObject]@{Single = $False; Ranged = $False; Z = $False; R = $False; OddEven = $False; RangeReversed = $False}
        $content = [PSCustomObject]@{Single = [PSCustomObject]@{}; Ranged = [PSCustomObject]@{}; Z = ''; R = ''; OddEven = ''; RangeReversed = ''}
        $Allpages = @(
           $Names
           $content
           )
    }
    process {
        $pagerange = $rangestring
    }
    end {
        if($global:debug) {
            write-host "check_pagerangetypes"
        }
        $reg1 = '^0*[1-9]\d*$'            # single numbers
        $reg2 = '^\d{1,5}-\d{1,5}$'       #'^[0-9]{0,5}-[0-9]{0,5}$' # number ranges separated with a hyphen
        $reg3 = '(?:z)'                     # with a z
        $reg4 = '(?:r)'                     # with a r
        $reg5 = '(?:odd|even)'              # with odd or even
        $phase1 = ''

        #$Collection = {$phase1}.Invoke()

        $rangearray = ($pagerange.Split(",")).ToLower().replace(' ' , '')
        $phase1 = $rangearray | Select-String $reg1 -AllMatches | %{$_.Line} | sort # single numbers only
        if($phase1.count -gt 0) { $Allpages[0].Single = $true; $Allpages[1].Single = @($phase1); }

        $phase1 = $rangearray | Select-String $reg2 -AllMatches | %{$_.Line} # number ranges
        if($phase1.count -gt 0) { $Allpages[0].Ranged = $true; $Allpages[1].Ranged = {$phase1}.Invoke(); }

        $phase1 = $rangearray | Select-String $reg3 -AllMatches | %{$_.Line} # max range option z
        if($phase1.count -gt 0) { $Allpages[0].Z = $true; $Allpages[1].Z = @($phase1); }

        $phase1 = $rangearray | Select-String $reg4 -AllMatches | %{$_.Line} # reverse range r
        if($phase1.count -gt 0) { $Allpages[0].R = $true; $Allpages[1].R = @($phase1); }

        $phase1 = $rangearray | Select-String $reg5 -AllMatches | %{$_.Line} # odds and evens
        if($phase1.count -gt 0) { $Allpages[0].OddEven = $true; $Allpages[1].OddEven = @($phase1); }

        $Allpages[1].RangeReversed = @(); # Prepare this for reverse ranges later.

        return $AllPages
    }
}
<#
Function DirectoryPath ($InitialDirectory) {
    $foldername.SelectedPath = $initialDirectory
	$loop = $true
    while($loop)
    {
        if ($foldername.ShowDialog() -eq "OK")
        {
	        $loop = $false
	        $folder += $foldername.SelectedPath
			return $folder
        } else
        {
            $res = [System.Windows.Forms.MessageBox]::Show($Global:WarningMessages.$Global:language.selectfoldererror, $Global:WarningMessages.$Global:language.selectfileerror2, [System.Windows.Forms.MessageBoxButtons]::RetryCancel)
            if($res -eq "Cancel")
            {
                #Ends script
                return
            }
        }
    }
    $foldername.Dispose()		
 }
#>
#---------------------- Validate Functions
<# Correct interpretation of Test-path to ensure the correct value is returned.
# https://stackoverflow.com/questions/31888580/a-better-way-to-check-if-a-path-exists-or-not-in-powershell

# Gather command meta data from the original Cmdlet (in this case, Test-Path)
$TestPathCmd = Get-Command Test-Path
$TestPathCmdMetaData = New-Object System.Management.Automation.CommandMetadata $TestPathCmd

# Use the static ProxyCommand.GetParamBlock method to copy 
# Test-Path's param block and CmdletBinding attribute
$Binding = [System.Management.Automation.ProxyCommand]::GetCmdletBindingAttribute($TestPathCmdMetaData)
$Params  = [System.Management.Automation.ProxyCommand]::GetParamBlock($TestPathCmdMetaData)

# Create wrapper for the command that proxies the parameters to Test-Path 
# using @PSBoundParameters, and negates any output with -not
#>
Function CheckSettingsFile () {

	$FilePath = $Global:ScriptPath + "\"+ "pdfsettings.json"
	#Check if file exists
	if (exists -path $FilePath) {
        updateStatus "statustext_log" "Startup: $($Global:WarningMessages.$Global:language.settingsfileexists)"
	}
	Else {
	    # This would indicate this is (probably) a first time run so we do some basic
		# setups based on the default installation
		# Create Output folder - defalt location is mydocuments\PDFTOOL-Output
		# Check that the mydocument\Apps folder exists and this tool is deployed there
		# in mydocuments\Apps\PDFTOOL
		# 	If not - send a warning that it may not run properly...
		# Check that QPDF is where it should be: mydocuments\Apps\Qpdf.. and if
		# not then unzip the version with the tool there.  Prompt to do so.
		# Check the existence of TEMPLATES and TEST EXAMPLES - set up Global paths to these is so.
		# 
		# Check for qpdf and if not then warn and stop
		#
		[string]$PWD = $PSScriptRoot
		if($Global:debug) { $mainfolder = "Github".ToUpper() } else {$mainfolder = "Apps".ToUpper()}
		#write-host $PWD ' - pwd' 
		#write-host "*$mainfolder\PROFESSIONALS*"
		#write-host $PWD.ToUpper() -like "*$mainfolder\PROFESSIONALS*"
		If($PWD.ToUpper() -like "*$mainfolder\PROFESSIONALS*") {
			# its in the right place 
			$Apps_Path = [environment]::getfolderpath("mydocuments") + "\" + $mainfolder
			$Path_QPDF = Get-ChildItem -Path "$Apps_Path\*QPDF*" -Directory
			if([string]$Path_QPDF.Length -gt 0){
				$qpdfisthere = Get-Childitem "$Path_QPDF\*" -recurse -include "qpdf.exe"
			}
			if([string]$qpdfisthere.length -gt 0) { 
				FileDetails -fileid 'qpdf_path' -filepath $WPFqpdf_Path.Text -warningnumber 9 -update
				$Global:Qpdf_Path = [string]$qpdfisthere.Directory
				$WPFqpdf_Path.Text = $Global:Qpdf_Path
				# UpdateSettings 'qpdf_path' $Global:Qpdf_Path					
			} else {
	            $res = [System.Windows.Forms.MessageBox]::Show($Global:WarningMessages.$Global:language.qpdflocationerror, $Global:WarningMessages.$Global:language.qpdflocationerror2, [System.Windows.Forms.MessageBoxButtons]::YesNo)				
	            if($res -eq "No")
	            {
	                #Ends script
					ShowMessagePopup $Global:WarningMessages.$Global:language.incompletedeployment 3	
					exit					
	            }
			}
		}
				#Create a new file and set basic defaults
		$mydocuments = [environment]::getfolderpath("mydocuments")
	    New-Item -Path $FilePath -ItemType "File"
		$settingspayload = @{
		  qpdf_path      = $Global:Qpdf_Path # If set above...
		  source_path      = $mydocuments 
		  output_path      = $mydocuments
		  extracts = ""
		  copies = ""
		  merges = ""
		  rotates = ""
		  watermarks = ""
          multifileinsert = ""
          multifilewatermark = ""
          attachments = "" 
		}
		$settingspayload | ConvertTo-Json -depth 100 | Out-File $FilePath		
	    #Write-host $Global:WarningMessages.$Global:language.newsettingsfile -f Green
        updateStatus "statustext_log" "Startup: $($Global:WarningMessages.$Global:language.newsettingsfile)"
		if($Global:Qpdf_Path.length -eq 0) {
			$wshell = New-Object -ComObject Wscript.Shell
			$wshell.Popup("On the first screen, please select the folder with QPDF files (bin).",0,"Note!",0x1 + 4096)	
		}
        $Global:IsFirstTime = $true
	}
	$Global:SettingsFile = $FilePath
    $Global:FileSelectionMethod	= "1"
	#Read more: https://www.sharepointdiary.com/2020/09/powershell-create-file.html#ixzz8CdGbx200
}
Function CheckQpdf ($newpath) {
	$workableqpdfpath = $newpath + "\qpdf.exe"	   
	if(!(checkpathexists $workableqpdfpath)){ # >0 = failure
    	# seems to have failed
		ShowMessagepopup $Global:WarningMessages.$Global:language.setupqpdfpathwarning 3
		$Global:Qpdf_Path = ''
		$WPFqpdf_Path.Text = ''		
#		FileDetails 'qpdf_path' $WPFqpdf_Path.Text 9	
#		UpdateSettings 'qpdf_path' ''			
#	} else {
#		FileDetails 'qpdf_path' $WPFqpdf_Path.Text
#		UpdateSettings 'qpdf_path' $WPFqpdf_Path.Text		
	}
}
Function EnableDisableRadioButtons {
    [CmdletBinding()]
    Param([Parameter(Mandatory=$false)]$GroupNumber,[Parameter(Mandatory=$false)][Switch]$enable)  
    $WPFmergegrid.Children | Where {
        $_.groupname.length -gt 0 -AND $_.groupname.substring(0,([int]$_.groupname.length - (1-$GroupNumber.length))) -eq "groupbox$Groupnumber"
    } | foreach {       
        $_.Isenabled = $enable
    }
}
Function UnCheckRadioButtons {
    [CmdletBinding()]
    Param([Parameter(Mandatory=$false)]$GroupNumber,[Parameter(Mandatory=$false)][Switch]$enable)
    $WPFmergegrid.Children | Where {
        $_.groupname.length -gt 0 -AND $_.groupname.substring(0,([int]$_.groupname.length - (1-$GroupNumber.length))) -eq "groupbox$Groupnumber"
    } | foreach {
        $_.IsChecked = $enable
    }
}
Function SetRadioButtons() {

	$selectedfiles = (($WPFmergefile1.text).length -gt 0),(($WPFmergefile2.text).length -gt 0), (($WPFmergefile3.text).length -gt 0), (($WPFmergefile4.text).length -gt 0), (($WPFmergefile5.text).length -gt 0)
    UnCheckRadioButtons # unchecks them all
    EnableDisableRadioButtons # disables them all

    # set radiobuttons to definethe order based on the selected files.  Default to 1-5, top to bottom
	$j = 1
    $k = $selectedfiles.count
	for($i=0; $i -lt $k; $i++) {
		if($selectedfiles[$i]) {
			switch ($j) 
			{
				1 { EnableDisableRadioButtons 5 -enable ; # enables only groupbox5 
						switch ($i)
						{
							0 {	 $WPFRB11.IsChecked = $true }
							1 {  $WPFRB12.IsChecked = $true }
							2 {  $WPFRB13.IsChecked = $true } 
							3 {  $WPFRB14.IsChecked = $true }
							4 {  $WPFRB15.IsChecked = $true }
						} break }
				2 { EnableDisableRadioButtons 6 -enable ; 
						switch ($i)
						{
							0 {	$WPFRB21.IsChecked = $true }
							1 { $WPFRB22.IsChecked = $true }
							2 { $WPFRB23.IsChecked = $true } 
							3 { $WPFRB24.IsChecked = $true }
							4 { $WPFRB25.IsChecked = $true }
						} }
				3 { EnableDisableRadioButtons 7 -enable ; 
						switch ($i)
						{
							0 {	$WPFRB31.IsChecked = $true }
							1 { $WPFRB32.IsChecked = $true }
							2 { $WPFRB33.IsChecked = $true } 
							3 { $WPFRB34.IsChecked = $true }
							4 { $WPFRB35.IsChecked = $true }
						} }
				4 { EnableDisableRadioButtons 8 -enable; 
						switch ($i)
						{
							0 {	$WPFRB41.IsChecked = $true }
							1 { $WPFRB42.IsChecked = $true }
							2 { $WPFRB43.IsChecked = $true } 
							3 { $WPFRB44.IsChecked = $true }
							4 { $WPFRB45.IsChecked = $true }
						} }				
				5 { EnableDisableRadioButtons 9 -enable ; 
						switch ($i)
						{
							0 {	$WPFRB51.IsChecked = $true }
							1 { $WPFRB52.IsChecked = $true }
							2 { $WPFRB53.IsChecked = $true } 
							3 { $WPFRB54.IsChecked = $true }
							4 { $WPFRB55.IsChecked = $true }
						} }	
			}
		$j++			
		}
	}

    # what we need now is to disable the radiobuttons where no file has been selected
    # e.g. if two files selected then not only the columns 3,4,5 of radiobuttons are all off
    # but also the radio buttons in columns 1,2 which are alongside the empty file selections

	for($i=0; $i -lt $k; $i++) {
        switch($selectedfiles[$i]) {
            $false {
                $opt = $i + 1
                $WPFmergegrid.Children | Where {
                $_.name -like "RB*$opt"
                } | foreach {
                    $_.Isenabled = $false
                }
            }
            default {}
        }
    }
}
Function UpdateJobNumbers ($init,$task,$job) {
<# From Settings file.
		  extracts = ""
		  copies = ""		  
		  merges = ""		  
		  rotates = ""		  
		  watermarks = ""		
#>
    if($init) {
		# Set jobnumbers
		$Global:JobNumbers.Add('extracts',([int]$SettingsObject.extracts).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('copies',([int]$SettingsObject.copies).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('merges',([int]$SettingsObject.merges).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('rotates',([int]$SettingsObject.rotates).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('watermarks',([int]$SettingsObject.watermarks).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('multifileinsert',([int]$SettingsObject.multifileinsert).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('multifilewatermark',([int]$SettingsObject.multifilewatermark).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('attachments',([int]$SettingsObject.attachments).ToString().PadLeft(5,'0'))
		$Global:JobNumbers.Add('mergemultifile',([int]$SettingsObject.mergemultifile).ToString().PadLeft(5,'0'))
	} else {
		switch ($task) {
			'extracts' { $Global:Jobnumbers['extracts'] = $job.ToString().PadLeft(5,'0') }
			'copies' { $Global:Jobnumbers['copies'] = $job.ToString().PadLeft(5,'0')}
			'merges' { $Global:Jobnumbers['merges'] = $job.ToString().PadLeft(5,'0') }
			'rotates' { $Global:Jobnumbers['rotates'] = $job.ToString().PadLeft(5,'0') }
			'watermarks' { $Global:Jobnumbers['watermarks'] = $job.ToString().PadLeft(5,'0') }						
			'multifileinsert' { $Global:Jobnumbers['multifileinsert'] = $job.ToString().PadLeft(5,'0') }						
			'multifilewatermark' { $Global:Jobnumbers['multifilewatermark'] = $job.ToString().PadLeft(5,'0') }						
			'attachments' { $Global:Jobnumbers['attachments'] = $job.ToString().PadLeft(5,'0') }						
		}
	}
	$WPFjobnumber1.text = $Global:JobNumbers.extracts
	$WPFjobnumber2.text = $Global:JobNumbers.copies
	$WPFjobnumber3.text = $Global:JobNumbers.merges
	$WPFjobnumber4.text = $Global:JobNumbers.rotates
	$WPFjobnumber5.text = $Global:JobNumbers.watermarks
	$WPFjobnumber6.text = $Global:JobNumbers.multifileinsert
	$WPFjobnumber7.text = $Global:JobNumbers.multifilewatermark
	$WPFjobnumber8.text = $Global:JobNumbers.attachments
}
Function CanIEnableMultiFunctionActions () {

    if (($Global:Multifilefolderpath) -AND (($Global:Multifilefolderoutputpath) -OR ($WPFmultifileoverwrite.IsChecked))) {
        $WPFmultifileinsert.IsEnabled = $True
        $WPFMultifilewatermark.IsEnabled = $True
        $Global:MultiFileActionsReady = $true
    } else {
        $WPFmultifileinsert.IsChecked = $false
        $WPFMultifilewatermark.IsChecked = $false
        $WPFmultifileinsert.IsEnabled = $false
        $WPFMultifilewatermark.IsEnabled = $false
        $Global:MultiFileActionsReady = $false
    }
    # for the next ine see here: https://powerintheshell.com/2015/10/21/psgui-powershell-raiseevent/
    $WPFmultifileinsert.RaiseEvent((New-Object -TypeName System.Windows.RoutedEventArgs -ArgumentList $([System.Windows.Controls.Button]::ClickEvent, $CheckedMultiFileEventHandler)))

}
Function ValidateFilePath ($cName, $cPath) {
    $tt = Get-PSCallStack | Select-Object command -Skip 1 -First 1
	if($global:debug) {
		write-host $tt.command
	}
    if((($cPath).length -gt 0) -and !(checkPathExists($cPath))) {
        ShowMessagepopup $Global:WarningMessages.$Global:language.filepathtamperedwith 3
        $Global:FilePathWarnings[$Global:FileDetails[$cName].warningnumber].visibility = "visible"
        FileDetails -fileid $cName -clean #-filepath (get-variable "WPF$cname" -valueOnly).Text -sizeboxnumber $Global:FileDetails[$cName].boxnumber -update
        return
    } else {
        $Global:FilePathWarnings[$Global:FileDetails[$cName].warningnumber].visibility = "hidden"
        FileDetails -fileid $cName -filepath (get-variable "WPF$cname" -valueOnly).Text -sizeboxnumber $Global:FileDetails[$cName].boxnumber -update #
    }
}
Function AssertValue ($varname,$default) {
		if(get-variable $varname -ValueOnly -eq $null) {return $default}
}
Function Validate-ValueTooBig ([string] $pageSelection, $filefield) { # called
	# we get the page selection for the specifically chosen field.  We need to establish that all the digits specified in the page string are smaller
	# or equal to the maximum number of pages
	$numbers = [int32[]]@()
    if($Global:FileDetails[$filefield].filesize.length -gt 0)  # if it has a filesize then we have selected a file...
    {
		$maxnum = [int]$Global:FileDetails[$filefield].filesize
		$numbers = (($pageSelection -replace "[^\d]", " ") -Replace "\s{1,}",",").Split(',') | Sort-Object -Property {[int]$_ }
		if(($numbers | measure -Maximum).Maximum -gt $maxnum) { 
			return $true 
		}		 
    }
    return $false
}
Function CheckPathExists($cPath) {
#Read more: https://www.sharepointdiary.com/2020/12/powershell-check-if-folder-exists.html#ixzz8D6n5lfM3
    try {
	    return (test-path -path "$cPath")
    }
    catch {
        return
    }
}
Function FieldValueMissing() {
 
 	$res = [System.Windows.Forms.MessageBox]::Show($Global:WarningMessages.$Global:language.fieldvaluemissing,$Global:WarningMessages.$Global:language.fieldvaluemissing2, [System.Windows.Forms.MessageBoxButtons]::OK)
	return
 }
Function Assertpath($path) {
	# Check path string has content and actally points to a file
	return (($path.length -gt 0) -and (exists -Path $path)) 
}
Function Check_pagerangetypes {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$true, ValueFromPipeline=$true, HelpMessage='Range of numbers and ranges in a string.')]
        [string[]]$rangestring
    )
    begin {
        $Names = [PSCustomObject]@{Single = $False; Ranged = $False; Z = $False; R = $False; OddEven = $False; RangeReversed = $False}
        $content = [PSCustomObject]@{Single = [PSCustomObject]@{}; Ranged = [PSCustomObject]@{}; Z = ''; R = ''; OddEven = ''; RangeReversed = ''}
        $Allpages = @(
           $Names
           $content
           )
    }
    process {
        $pagerange = $rangestring
    }
    end {

        $reg1 = '^0*[1-9]\d*$'            # single numbers
        $reg2 = '^\d{1,5}-\d{1,5}$'       #'^[0-9]{0,5}-[0-9]{0,5}$' # number ranges separated with a hyphen
        $reg3 = '(?:z)'                     # with a z
        $reg4 = '(?:r)'                     # with a r
        $reg5 = '(?:odd|even)'              # with odd or even
        $phase1 = ''

        #$Collection = {$phase1}.Invoke()

        $rangearray = ($pagerange.Split(",")).ToLower().replace(' ' , '')
        $phase1 = $rangearray | Select-String $reg1 -AllMatches | %{$_.Line} | sort # single numbers only
        if($phase1.count -gt 0) { $Allpages[0].Single = $true; $Allpages[1].Single = @($phase1); }

        $phase1 = $rangearray | Select-String $reg2 -AllMatches | %{$_.Line} # number ranges
        if($phase1.count -gt 0) { $Allpages[0].Ranged = $true; $Allpages[1].Ranged = {$phase1}.Invoke(); }

        $phase1 = $rangearray | Select-String $reg3 -AllMatches | %{$_.Line} # max range option z
        if($phase1.count -gt 0) { $Allpages[0].Z = $true; $Allpages[1].Z = @($phase1); }

        $phase1 = $rangearray | Select-String $reg4 -AllMatches | %{$_.Line} # reverse range r
        if($phase1.count -gt 0) { $Allpages[0].R = $true; $Allpages[1].R = @($phase1); }

        $phase1 = $rangearray | Select-String $reg5 -AllMatches | %{$_.Line} # odds and evens
        if($phase1.count -gt 0) { $Allpages[0].OddEven = $true; $Allpages[1].OddEven = @($phase1); }

        $Allpages[1].RangeReversed = @(); # Prepare this for reverse ranges later.

        return $AllPages
    }
}
Function CheckIllegalPageOptions {
    param([ValidatePattern('^[-.,RZrz0-9]*$')][string]$pagerange)
}
Function GetSetLastModifiedDate {
    [CmdletBinding()]
    param (
        [Parameter(Position=0, Mandatory=$false, ValueFromPipeline=$true, HelpMessage='Filepath of file to get')]
        [string[]]$filepath,
        [Parameter(Position=1, Mandatory=$false, ValueFromPipeline=$true, HelpMessage='Array of files with dates to update')]
        [hashtable]$filedetails,
        [switch]$get
    )
    begin {
        $fffshell = New-Object -COMObject Shell.Application       
    }
    process {
    }
    end {

        if($get) {
            $folder = Split-Path $filepath
            $file = Split-Path $filepath -Leaf
            $shellfolder = $fffshell.Namespace($folder)
            $shellfile = $shellfolder.ParseName($file)

            # Release the COM object used to get the last modified date
            [System.Runtime.InteropServices.Marshal]::ReleaseComObject([System.__ComObject]$fffShell) | Out-Null

            # actual date retrieved will be offset positively by timeone difference from UTC (e.g. CEST (summertime) is 1 hour)
            # so actual time is 12:04 but date reported will be 13:04.  We need to remove the offset (we do this in minutes)
            return ($shellfile.ModifyDate).AddMinutes((($(get-timezone).BaseUtcOffset.TotalMinutes) * -1))

        } else {
            $filedetails.GetEnumerator() | foreach {
                $itemarray = $($_.Value)
                $file = Get-Item $itemarray[0]
                $file.LastWriteTime = $itemarray[1]
            }
            return
        }
    }
}

[System.Windows.RoutedEventHandler]$Script:recheckfile = {
    param ($sender,$e)
    ValidateFilePath $sender.name $sender.text
}
[System.Windows.RoutedEventHandler]$Script:removefileselection = {
    param ($sender,$e)
	#write-Host 'sender ' $sender.name
	#switch ($($this.Name))
	switch ($sender.name)	
	{
		'Removemergefile1' {$Global:selected_mergefile1 = "";$WPFmergefile1.text = "";$WPFmergefile1size.text = "0";SetRadiobuttons;Filedetails -fileid "mergefile1" -clean}
		'Removemergefile2' {$Global:selected_mergefile2 = "";$WPFmergefile2.text = "";$WPFmergefile2size.text = "0";SetRadiobuttons;Filedetails -fileid "mergefile2" -clean}
		'Removemergefile3' {$Global:selected_mergefile3 = "";$WPFmergefile3.text = "";$WPFmergefile3size.text = "0";SetRadiobuttons;Filedetails -fileid "mergefile3" -clean}
		'Removemergefile4' {$Global:selected_mergefile4 = "";$WPFmergefile4.text = "";$WPFmergefile4size.text = "0";SetRadiobuttons;Filedetails -fileid "mergefile4" -clean}
		'Removemergefile5' {$Global:selected_mergefile5 = "";$WPFmergefile5.text = "";$WPFmergefile5size.text = "0";SetRadiobuttons;Filedetails -fileid "mergefile5" -clean}
		'removemultimergefolder' {$Global:multimergefolderpath = "";$WPFmultimergefolderpath.text = "";$WPFmultimergefilepathwarning.visibility = "hidden";Filedetails -fileid "multimergefolderpath" -clean}				
		'removeoverlayfile' {$Global:selected_overlayfilepath = "";$WPFoverlayfilepath.text = "";$WPFoverlayfilesize.text = "0";Filedetails -fileid "Overlayfilepath" -clean}
		'removerotatefile' {$Global:selected_rotatefilepath = "";$WPFrotatefilepath.text = "";$WPFrotatedocument.IsChecked = $false;$WPFrotatepageselection.text = "0";$WPFrotatefilesize.text = "0";$WPFmaximumnumbersrotate.text = "0";Filedetails -fileid "rotatefilepath" -clean}
		'removeinsertfile1' {$Global:selected_insert_sourcefile1 = "";$WPFinsert_sourcefile1.text = "";$WPFfile1pageselection.text = "";$WPFextractastyped.IsChecked = $false;$WPFinsert_sourcefile1Size.text = "0";$WPFmaxnumbersextract.text = "0";Filedetails -fileid "insert_sourcefile1" -clean}
		'removeinsertfile2' {$Global:selected_insert_sourcefile2 = "";$WPFinsert_sourcefile2.text = "";$WPFfile2pageselection.text = "";$WPFcopyastyped.IsChecked = $false;$WPFinsert_sourcefile2Size.text = "0";$WPFmaxnumberscopy.text = "0";Filedetails -fileid "insert_sourcefile2" -clean}
		'removemultifilefolder' {$Global:MultiFileFolderPath = "";$WPFMultiFileFolderPath.text = "";$WPFmultifilepathwarning.visibility = "hidden";Filedetails -fileid "multifilefolderpath" -clean}
		'removemultifilefolderoutput' {$Global:MultiFileFolderoutputpath = "";$WPFMultiFileFolderoutputpath.text = "";$WPFmultifileoutputpathwarning.visibility = "hidden";Filedetails -fileid "multifilefolderoutputpath" -clean}
		'removemultifile' {$Global:MultiFileInsert = "";$WPFmultiinsertsourcefile.text = "";$WPFmultisource_pathwarning.visibility = "hidden";Filedetails -fileid "MultiInsertsourcefile" -clean}				
		'Removeattachmentfile' {$Global:selected_attachmentfile = "";$WPFattachmentfile.text = "";$WPFcurrentattachments.text = "0";$WPFattachmentfilesize.text = "0";$WPFattachmentpathwarning.visibility = "hidden";Filedetails -fileid "attachmentfile" -clean}				
	}
}
[System.Windows.RoutedEventHandler]$Script:Pages_Help = {
    param ($sender,$e)
	$Global:tab = $WPFmaintabs.SelectedIndex
	$WPFmaintabs.SelectedIndex = 7;
}
[System.Windows.RoutedEventHandler]$Script:ClearLog = {
    param ($sender,$e)
	$WPFstatustext_log.Text = ""
}
[System.Windows.RoutedEventHandler]$Script:CopyLog = {
    param ($sender,$e)
	$WPFstatustext_log.Text | Set-Clipboard
    ShowMessagePopup "Log copied to clipboard" 4
}
[System.Windows.RoutedEventHandler]$Script:ClosePopupHandler = {
    param ($sender,$e)
	$Global:IsFirstTime = $null
    $whichpopup = ($sender.name).substring(11)
    $whichgrid = "WPFpopup$whichpopup"
    switch ($whichpopup) {
        "settings" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "insert" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "merge" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "rotate" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "watermark" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "multifile" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "message" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
        "attachment" {(get-variable "$whichgrid" -valueOnly).IsOpen = $false}
    }

}
[System.Windows.RoutedEventHandler]$Script:PopupHandler = {
    param ($sender,$e)
    $whichpopup = ($sender.name).substring(9)
    #$WPFpopupSettings.IsOpen = $true
    #$WPFpopupInsert.IsOpen = $true
    $whichgrid = "WPFpopup$whichpopup"
    switch ($whichpopup) {
        "settings" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "insert" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "merge" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "rotate" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "watermark" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "multifile" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "messages" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
        "attachment" {(get-variable "$whichgrid" -valueOnly).IsOpen = $true}
    }
}
[System.Windows.RoutedEventHandler]$Script:JobDoneShowFolderHandler = {
    param ($sender,$e)
    $WPFpopupJobDonefolder.IsOpen = $false

    $split = $global:LastJobOutputfilepath -split '\\'
    $ExplorerWindowName = $split[$split.Count-1]

    #write-host $ExplorerWindowName
    #write-host $global:LastJobOutputfilepath

    ii $global:LastJobOutputfilepath

    $app = New-Object -COM 'Shell.Application'
    $app.Windows() | ForEach-Object {
        $locURL = $_.LocationURL
        if($locURL.Contains($ExplorerWindowName)) {
            $winHWND = $_.HWND
        }
    }

    if(!$winHWND -eq $null) {
        [SFW]::SetForegroundWindow($winHWND) 
    }

    # Un-minimize if minimized and then bring to the foreground
    #SetWindowState -Style MINIMIZE -MainWindowHandle $winHWND
    #SetWindowState -Style RESTORE -MainWindowHandle $winHWND
}
<#
[System.Windows.RoutedEventHandler]$Script:JobDoneShowFileHandler = {
    param ($sender,$e)
}
#>
function Is-Numeric ($Value) {
    return $Value -match "^[\d\.]+$"
}

#---------------------- Validate Functions

#----------------------  Settings Functions

[System.Windows.RoutedEventHandler]$Script:settings_qpdfButtonHandler = {
#    param ($sender,$e)
	$WPFqpdfpathwarning.visibility = "hidden"
	$x = get-folder $WPFqpdf_path.Text 'Please locate the QPDF bin folder. Scroll down to see the currently selected folder.'
	$Global:Qpdf_Path = $x
	$WPFqpdf_Path.Text = $x
	# Check that is works from here and if so set global...
	CheckQpdf $WPFqpdf_Path.Text
	FileDetails -fileid 'qpdf_path' -filepath $WPFqpdf_Path.Text -sizeboxnumber 9 -update
	UpdateSettings 'qpdf_path' $WPFqpdf_Path.Text	
}
[System.Windows.RoutedEventHandler]$Script:settings_sourceButtonhandler = {
#    param ($sender,$e)
	$WPFsourcepathwarning.visibility = "hidden"
	$x = get-folder $WPFSource_Path.Text 'Please select the default folder for source PDF files. Scroll down to see the currently selected folder.'
	$Global:Source_path = $x
	$WPFSource_Path.Text = $x
	FileDetails -fileid 'source_path' -filepath $WPFSource_Path.Text -sizeboxnumber 10 -update
	UpdateSettings 'source_path' $WPFSource_Path.Text
}
[System.Windows.RoutedEventHandler]$Script:settings_outputButtonhandler = {
#    param ($sender,$e)
	$WPFoutputpathwarning.visibility = "hidden"
	$x = get-folder $WPFOutput_Path.Text 'Please select the default folder for source PDF files. Scroll down to see the currently selected folder.'
    $Global:Output_path = $x	
	$WPFOutput_path.Text = $x	
	FileDetails -fileid 'output_path' -filepath $WPFOutput_path.Text -sizeboxnumber 11 -update
	UpdateSettings 'output_path' $WPFOutput_path.Text	
}
[System.Windows.RoutedEventHandler]$Script:FileSelectionDialogEventHandler = {

	if ($WPFOGVFileSelection.IsChecked) { # OGV File Selection dialog option chosen
        $Global:FileSelectionMethod = $false
	} else {

        $Global:FileSelectionMethod = $True
	}

}
[System.Windows.RoutedEventHandler]$Script:KeepModifiedDateHandler = {

	if ($WPRetainLastModifiedDate.IsChecked) { # Keep Last Modified Date option chosen
        $Global:KeepLastModifiedDate = $True
    } else {
        $Global:KeepLastModifiedDate = $False
    }
}
[System.Windows.RoutedEventHandler]$Script:SimplifyHandler = {

# run through all tabbed grids, hide all elements tagged with complex,
# move all elements tagged with "simple" & "_mu" (move Up) "_md" (move down) "_ml" (move left) "_mr" (move right)
# tags with "simple_m?" will have a number appended which is what is then used to move them. e.e.g simple_mu_100 = move up 100 or simple_mu_-100 

        $grids = @($WPFinsertextractgrid.children,$WPFmergegrid.Children,$WPFmultifilegrid.Children )

        $i = 0
        $grids | foreach {

            #Hide
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "complex"
            } | foreach {
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    $_.visibility = "Hidden"
                } else {
                    $_.visibility = "Visible"
                }
            }
            #Move up
            $tagged = $grids[$i] | Where {$_.tag.length -gt 0 -AND $_.tag -match "simple_mu"} 
            $tagged | foreach {
                $_.tag -match "simple_mu_(.*)_U"
                $mv = [int]$matches[1]
                $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    [int]$nr[1] += $mv
                } else {
                    [int]$nr[1] -= $mv
                }
                $_.Margin = [string]$nr -join ","
            }
            #Move down
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "simple_md"
            } | foreach {
                $_.tag -match "simple_md_(.*)_D"
                $mv = [int]$matches[1]
                $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    [int]$nr[3] += $mv
                } else {
                    [int]$nr[3] -= $mv
                }
                $_.Margin = [string]$nr -join ","
            }
            #Move left
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "simple_ml"
            } | foreach {
                $_.tag -match "simple_ml_(.*)_L"
                $mv = [int]$matches[1]
                $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    [int]$nr[0] += $mv
                } else {
                    [int]$nr[0] -= $mv
                }
                $_.Margin = [string]$nr -join ","
            }
            #Move right
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "simple_mr"
            } | foreach {
                $_.tag -match "simple_mr_(.*)_R"
                $mv = [int]$matches[1]
                $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    [int]$nr[2] += $mv
                } else {
                    [int]$nr[2] -= $mv
                }
                $_.Margin = [string]$nr -join ","
            }
            #Set Width
            $nr = ""
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "simple_sw"
            } | foreach {
                $_.tag -match "simple_sw_(.*)_W"
                $mv = [int]$matches[1]
                $nr = $_.width 
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    $nr += $mv
                } else {
                    $nr -= $mv
                }
                $_.Width = [string]$nr
            }
            #Set Height
            $hgt = $false
            $grids[$i] | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "simple_rh"
            } | foreach {
                $_.tag -match "simple_rh_(.*)_H"
                $mv = [int]$matches[1]
                if((Is-Numeric ($_.margin.left))) {
                    $nr = @()
                    $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
                    $hgt=$false
                }
                if((Is-Numeric $_.height)) {
                    $nr = ""
                    $nr = $_.height #.Tostring()
                    $hgt=$true
                }
	            if ($WPFhideChoices.IsChecked) { # OGV File Selection dialog option chosen
                    if(!$hgt) {
                        [int]$nr[3] -= $mv
                    } else {
                        $nr += $mv
                    }
                } else {
                    if(!$hgt) {
                        [int]$nr[3] += $mv
                    } else {
                        $nr -= $mv
                    }
                }
                if(!$hgt) {
                    $_.Margin = [string]$nr -join ","
                } else {
                    $_.height = [string]$nr
                }
            }
            $i++
        }
<#
	} else {

        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "complex"
        } | foreach {
            $_.visibility = "visible"
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "simple"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[1] += 50
            $_.Margin = $nr -join ","
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "simple_ml"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[0] += 457
            $_.Margin = $nr -join ","
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "_sh"
        } | foreach {
            $nr = $_.width
            [int]$nr += 130
            $_.Width = $nr
        }
        $WPFPageListBlock.Margin = "92,293,0,0" 
        $WPFExtractWhiteBox.height = 69

# Merge
        $WPFmergegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "complex"
        } | foreach {
            $_.visibility = "Visible"
        }
        $WPFmergegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "_rh"
        } | foreach {
            $nr = $_.height 
            [int]$nr += 127
            $_.height = $nr
        }
        $nr = @()
        $WPFmergegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "simple"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[1] += 126
            $_.Margin = $nr -join ","
        }

# MultiFile
        $WPFmultifilegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "complex"
        } | foreach {
            $_.visibility = "Visible"
        }
        $WPFmultiwhitebox.height = 61
        $WPFMultioverlayoption.ischecked = $false

        $WPFmultifilegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "simple"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[1] += 60
            $_.Margin = $nr -join ","
        }
        # and up a bit more for these...
        $WPFmultifilegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "_sh"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[1] += 20
            $_.Margin = $nr -join ","
        }
        # and up a bit more for these...
        $WPFmultifilegrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "_mh"
        } | foreach {
            $nr = (($_.margin).left, ($_.margin).top, ($_.margin).right, ($_.margin).bottom)
            [int]$nr[1] += 60
            $_.Margin = $nr -join ","
        }
	}
#>
}

<# For reference only
$Form.Content.Children | Where {
    $_ -is [System.Windows.Controls.Button] -AND $This.Name  -eq "WPFoutputselect" # $_.Name
} | ForEach {
    $_.AddHandler([System.Windows.Controls.Button]::ClickEvent, $settings_buttonsHandler)
    #$_.IsChecked = $False
}
#$Form.Content.Children | Where {
#    $_ -is [System.Windows.Controls.Button]
#} | ForEach {
#    $_.AddHandler([System.Windows.Controls.CheckBox]::CheckedEvent, $CheckBoxChecked)
#}
#>
<#----------------------  Insert, Copy, Remove Functions
# Comments
# 1st - to extract pages we convert the pages to extract into the opposite selection of pages to keep. We then extract those pages (the ones to keep) into another file
# 2nd. If Leave behind chosen.  We do nothing else.
# 3rd. If Remove pages, we then create a new file with only the pages not specified in it.
# - check file 1 selected can be found.  Do the same for file 2.
# - get page ranges and proces into pages to leave behind
# - extract pages specified into single pages using original filename and numbering
# - if leave behind specified then we leave the original file untouched
# - if concatenate pages extracted into new file then merge pages into new file tagged -new.pdf
# - if remove pages specified, then create new file with only pages not selected to delete

#	extract 4 individual pages
#		qpdf --split-pages thesis.pdf --pages thesis.pdf 1-4 -- thesis3.pdf
#	concatenate these into a new file. This will select the pages in nmerical order
#		qpdf --empty --pages thesis3-?.pdf -- thesis-new.pdf
#	remove the extract pages from the original file, only keeping the ones not specified
#		qpdf thesis.pdf --pages 5-z -- thesis-old.pdf
#>

#Insert Pages
[System.Windows.RoutedEventHandler]$Script:CheckedEventHandler = {

    #$buttons = $WPFInsertExtractGrid.Children | Where {
    #    $_ -is [system.windows.controls.radiobutton] -and $_.IsChecked
    #} | Select Name

	if ($WPFExtractCopy_extract.IsChecked) { # Add pages from file 2 to 1

        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "inserttag3"
        } | foreach {
            $_.Isenabled = $true
        }
        $WPFinsertextractgrid.Children | Where {
#            $_.tag.length -gt 0 -AND $_.tag -match "inserttag4"
            $_.tag.length -gt 0 -AND @($_.tag | Select-String -Pattern '^inserttag4') #$_.tag -match "^inserttag4*"
        } | foreach {
            $_.Isenabled = $true
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "inserttag1"
        } | foreach {
            $_.Isenabled = $false
        }

        # Clean selected file 1
      #  FileDetails -fileid 'insert_sourcefile2' -clean

	} else {
		#ExtractCopy_Copy is checked - Extract pages from file 1
		
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "inserttag1"
        } | foreach {
            $_.Isenabled = $true
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -match "inserttag3"
        } | foreach {
            $_.Isenabled = $true
        }
        $WPFinsertextractgrid.Children | Where {
            $_.tag.length -gt 0 -AND @($_.tag | Select-String -Pattern '^inserttag4')
        } | foreach {
            $_.Isenabled = $false
        }

     #   FileDetails -fileid 'insert_sourcefile1' -clean
	}

        # reset defaults on this tab
        $WPFinsert_sourcefile1.text = ""
        $WPFinsert_sourcefile2.text = ""
        $WPFFile1PageSelection.text = ""
        $WPFFile2PageSelection.text = ""
        $WPFFile1PageNo.text = ""
        $WPFmaxnumberscopyto.text = "0"
        $WPFmaxnumberscopy.text = "0"
        $WPFmaxnumbersextract.text = "0"
        $WPFinsert_sourcefile1Size.text = "0"
        $WPFinsert_sourcefile2Size.text = "0"
        $WPFExtractedFileName.text = ""
        $WPFSinglePages.IsChecked = $false
        $WPFCopyAsTyped.Ischecked = $false
        $WPFExtractAsTyped.Ischecked = $false
        $WPFInsertlocation_end.Ischecked = $true
        $WPFRemoveLeave_Leave.Ischecked = $true
        $WPFAftercopy_Leave.Ischecked = $true

}
[System.Windows.RoutedEventHandler]$Script:AllPagesEventHandler = {

	if ($WPFExtractAsTyped_AllPages.IsChecked) { # extract all pages
        # turn on "separate each extract page"
        $WPFSinglepages.IsChecked = $true
        $WPFFile1pageSelection.Text = ""
        $WPFFile1pageSelection.IsEnabled = $false
        $WPFExtractAsTyped.Ischecked = $false
        $WPFExtractAsTyped.Isenabled = $false

    } else {
        $WPFSinglepages.IsChecked = $false
        $WPFFile1pageSelection.IsEnabled = $true
        $WPFExtractAsTyped.Isenabled = $true
    }

	if ($WPFCopyAsTyped_AllPages.IsChecked) { # extract all pages
        $WPFFile2pageSelection.Text = ""
        $WPFFile2pageSelection.IsEnabled = $false
        $WPFCopyAsTyped.Ischecked = $false
        $WPFCopyAsTyped.Isenabled = $false
    } else {
        $WPFFile2pageSelection.IsEnabled = $true
        $WPFCopyAsTyped.Isenabled = $true
    }
}
[System.Windows.RoutedEventHandler]$Script:SinglePagesEventHandler = {

	if (!$WPFSinglepages.IsChecked) { # extract all pages
        $WPFFile1pageSelection.IsEnabled = $true
        $WPFExtractAsTyped.Isenabled = $true
        $WPFExtractAsTyped_AllPages.IsChecked = $false
    }
}
[System.Windows.RoutedEventHandler]$Script:insert_selectfile1 = {
    # we need to call this before file selection to ensure that we can catch the path error and show the right message from $Global:FilePathWarnings
	FileDetails -fileid 'insert_sourcefile1' -sizeboxnumber 0 -warningnumber 3 -update # Store file info. the 0 is the pages number box index
    $x = GetFileFolder
#    if($Global:FileSelectionMethod) {
#	    $x = File $Global:Source_path
#    } else {
#        $x = (Get-ChildItem "$Global:Source_path" -Filter "*.pdf" -recurse | select mode, name, lastwritetime, length, @{Name = 'Folder path'; Expression = {($_.fullname)}} | Out-GridView -Title "List of all PDF files - Please select one file..." -OutputMode single).text
#    }
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFinsert_sourcefile1.Text = $x
	    $Global:selected_insert_sourcefile1 = $x
		FileDetails -fileid 'insert_sourcefile1' -filepath $WPFinsert_sourcefile1.Text -update # Store file info. the 0 is the pages number box index
		$IsItOk = pagesinfo 'insert_sourcefile1' #store and Update main pages box number
        if(!$IsItOk) {
            return
        }
		# we now update the relevant labels with page numbers as maximums for selection and targeting
		$WPFmaxnumberscopyto.text = $Global:FileDetails['insert_sourcefile1'].filesize
		$WPFmaxnumbersextract.text = $Global:FileDetails['insert_sourcefile1'].filesize
		
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename # (Get-Item $WPFinsert_sourcefile1.Text).Basename $Global:defaultdestination 
		if($WPFextractCopy_Copy.Ischecked) {
			$WPFextractedFileName.text = $Global:FileDetails['insert_sourcefile1'].basename + '-' + $Global:FileDetails['insert_sourcefile2'].basename
		} else {
			$WPFExtractedFileName.text = $basename	
		}
		if(($WPFFile1PageNo.text).length -gt 0) { # we have entered some page selections already - check they dont exceed file length
     		if (Validate-ValueTooBig $WPFFile1PageNo.Text 'insert_sourcefile1'){
				ShowMessagepopup $Global:WarningMessages.$Global:language.file1pagenoillegal 3
     		}		
		}
	} else {
        FileDetails -fileid 'insert_sourcefile1' -clean
    }
}
[System.Windows.RoutedEventHandler]$Script:insert_selectfile2 = {
	FileDetails 'insert_sourcefile2' -sizeboxnumber 1 -warningnumber 4 -update # Store file info. the 0 is the pages number box index
    $x = GetFileFolder
#    if($Global:FileSelectionMethod) {
#	    $x = File $Global:Source_path
#    } else {
#        $x = (Get-ChildItem "$Global:Source_path" -Filter "*.pdf" -recurse | select mode, name, lastwritetime, length, @{Name = 'text'; Expression = {($_.fullname)}} | Out-GridView -Title "List of all PDF files - Please select one file..." -OutputMode single).text
#    }
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFinsert_sourcefile2.Text = $x	
	    $Global:selected_insert_sourcefile2 = $x	
		FileDetails -fileid "insert_sourcefile2" -filepath $WPFinsert_sourcefile2.Text -update
		$IsItOk = pagesinfo "insert_sourcefile2"
        if(!$IsItOk) {
            return
        }
		$WPFmaxnumberscopy.text = $Global:FileDetails['insert_sourcefile2'].filesize		
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename # (Get-Item $WPFinsert_sourcefile2.Text).Basename
		#$basename = (Get-Item $insert_sourcefile2.Text).Basename
		if($WPFextractCopy_Copy.Ischecked) {
			$WPFextractedFileName.text = $Global:FileDetails['insert_sourcefile1'].basename + '-' + $Global:FileDetails['insert_sourcefile2'].basename
		} else {
			$WPFExtractedFileName.text = $basename	
		}		
	} else {
        FileDetails -fileid 'insert_sourcefile2' -clean
    }
    # small addition, if the file length is only 1 page then we disable the option to copy it with the page removed.
    if($Global:FileDetails['insert_sourcefile2'].filesize -eq 1) {
        $WPFAfterCopy_Remove.IsEnabled = $false
    } else {
        $WPFAfterCopy_Remove.IsEnabled = $true
    }
}
[System.Windows.RoutedEventHandler]$Script:CheckUseAsIs = {
    param ($sender,$e)
    switch ($sender.name) {    
        'File1PageSelection' {if(($WPFFile1PageSelection.text).length -gt 0) {
                                    $WPFExtractAsTyped.isChecked = $false
                                    $WPFExtractAsTyped.isEnabled = $true
                                   } else {
                                    $WPFExtractAsTyped.isChecked = $false
                                    $WPFExtractAsTyped.isEnabled = $false
                                   }
                                 }
        'File2PageSelection' {if(($WPFFile2PageSelection.text).length -gt 0) {
                                    $WPFCopyAsTyped.isChecked = $false
                                    $WPFCopyAsTyped.isEnabled = $true
                                   } else {
                                    $WPFCopyAsTyped.isChecked = $false
                                    $WPFCopyAsTyped.isEnabled = $false
                                   }
                                 }
        'MultiFilePageSelection' {if(($WPFMultiFilePageSelection.text).length -gt 0) {
                                    $WPFMultiInsertAsTyped.isChecked = $false
                                    $WPFMultiInsertAsTyped.isEnabled = $true
                                   } else {
                                    $WPFMultiInsertAsTyped.isChecked = $false
                                    $WPFMultiInsertAsTyped.isEnabled = $false
                                   }
                                 }
        }
}
[System.Windows.RoutedEventHandler]$Script:ExtractPages = {
	# Check data has been provided necessary to extract pages
	# Check file path and if it exists
	#write-Host 'starting module...'
    updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.processstartup)"
	#write-host $Global:WarningMessages.$Global:language.processstartup
	if ($Global:selected_insert_sourcefile1) {
		if (exists -Path $Global:selected_insert_sourcefile1) {
		    #Write-host $Global:WarningMessages.$Global:language.file1exists -f Yellow
            updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.file1exists)" -Append
		} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file1missing 3
		    #Write-host $Global:WarningMessages.$Global:language.file1missing -f Yellow				
		    #FieldValueMissing	
			return
		}
	} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file1notselected 3
		    #Write-host $Global:WarningMessages.$Global:language.file1notselected -f Yellow				
		    #FieldValueMissing
			return	
	}
	# Get page ranges and convert to >> inclusive << page ranges (i.e. we invert the selection)
	if ((($WPFFile1PageSelection.text).length -gt 0) -or $WPFExtractAsTyped_AllPages.IsChecked) {
		    #Write-host $Global:WarningMessages.$Global:language.pageselectionpresent -f Yellow
            updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.pageselectionpresent)" -Append
            if (!$WPFExtractAsTyped_AllPages.IsChecked) {
			    # final check no illegal page params
                try {
                    CheckIllegalPageOptions $WPFFile1PageSelection.text
                } catch {
		            ShowMessagepopup $Global:WarningMessages.$Global:language.illegalpageparams 3
		    	    #Write-host $Global:WarningMessages.$Global:language.illegalpageparams -f Yellow		
				    #FieldValueMissing
				    return
                }
    			if (Validate-ValueTooBig $WPFFile1PageSelection.Text 'insert_sourcefile1'){
	    			ShowMessagepopup $Global:WarningMessages.$Global:language.pageselectiontolarge 3
		    		#FieldValueMissing
			        return				
     		    }
            }

			#
			# [1] Gather and convert the ranges into a consolidated set of numbers and ranges
			#
			# convertrangetohash $ranges
			$filelength = [int]$Global:FileDetails['insert_sourcefile1'].filesize 
            if (!$WPFExtractAsTyped_AllPages.IsChecked) {
			    $ranges = $WPFFile1PageSelection.text  #'4, 2, 5, 14-12,16-18,20-10,r3-r1,285-290,r1-r4,388-z,z'#,r55,420-440:even,450-470:odd'
            } else {
                $ranges = "1-z"
            }
			
			# $Global:outcome = @() # New-Object -TypeName PsCustomObject
			$Global:rangeStrings = [PSCustomObject]@{}
			$names = @("Extract","Remove")
            # We break down the pages to retain by removing those we want to extract.  Then recreating the file with the retained page ranges.
			FinaliseRangeSelectionStrings $ranges $filelength $names 
						
			if($WPFextractedFileName.length -lt 1) {$WPFextractedFileName.text = $Global:FileDetails['insert_sourcefile1'].basename}

            # The following line highlights that to remove a page from a file, we recreate the file with the remaining pages.  QPDF doesnt remove pages.
            # The next line starts with the original file for formatting etc, then says get "--pages" from this file.  Now we specify what pages in the next bit...
            # The f
			$Global:Params = '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" --pages ' + '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" '						

			if($WPFExtractAsTyped.Ischecked) {
				$Global:rangeStrings.Extract = $WPFFile1PageSelection.text
			}

			#Check destination is available otherwise use default of 'my documents'
			if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
				$outputpath = $Global:DestinationDefault.trim()
			} else {
				$outputpath = $Global:Output_path.trim()
			}			

			#Update job numbers
			$job = ([int]$Global:JobNumbers.extracts + 1).ToString().PadLeft(5,'0')
    		$joblist = [ordered]@{} # store the actions to execute
	
            $n1 = ($Global:rangeStrings.Extract) -join "," 
            $n2 = ($Global:rangeStrings.Remove) -join "," 

			if($WPFRemoveLeave_Remove.IsChecked) {
				# If we check option to remove pages from original (checkbox RemoveLeave_Remove) then
				#	- We extract the specified pages into a new file
				#	- We create a copy of the original with the pages removed
				#write-Host 'Extracting pages to a new file and creating a reduced version of the original with the extracted pages removed...'
                updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.extracttosinglefiles)" -Append
                
                $jobstring = $n1 + ' -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-extracted.pdf"'
				$joblist.Add('Extract',$jobstring)						

                $jobstring = $n2 + ' -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim()  + '-modified.pdf"'
				$joblist.add('Remove',$jobstring)				
				
			} else {
				# If we DONT check option to remove pages from original (checkbox RemoveLeave_Remove) then
				#	- We extract the specified pages into a new file				
                updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.extracttonew)" -Append

                $jobstring = $n1 + ' -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-extracted.pdf"'
				$joblist.Add('Extract',$jobstring)				
			}

			#Execute!!
			$baseParams = $Global:Params # we need to save this for the following loop otherwise we keep growing Global:Params.  Probably there is smarter code here!!!
			$i = 0

            #Capture log
            StartJobLogging "Extract Pages" $Job
            UpdateLogVars $Global:ExtractPagesLog
            vardump $Global:ExtractPagesLog
            $global:LastJobOutputfilepath = $outputpath


			$joblist.GetEnumerator() | ForEach-Object {	
				# check if they want extracted pages in single pages. if so update params accordingly.	
				$updatedbaseparams = If($WPFSinglePages.IsChecked -and $($_.Key) -eq "Extract") {$baseParams.replace(" --pages"," --split-pages --pages")} else {$baseparams}
				$Global:Params = $updatedbaseParams
    			$Global:Params += $($_.Value)
				$i++

                #Capture execution params in logfile
                AppendJobEntryToLog $i 

				if($i -lt $joblist.count) {
					ExecutePDFUtility $false 'extracts' $Job # multiple jobs - surpress popup until the last one
				} else {
					ExecutePDFUtility $true	'extracts' $Job # last job - show popup of completion.
				}
			}
            # CLose Log
            StopJobLogging
		} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.pageselectionMissing 3
			return
	}
}
[System.Windows.RoutedEventHandler]$Script:CopyPages = {

	# combining pages from file 2 into file 1 at a certain spot requires the following logic
	# GET Source PAGES
	#	For each of the page ranges specified to copy from file 2, we extract those sections into new files
	#	- To insert into file1 at the beginning we simply combine file2 page files (in numeric order) and ending with file 1 into an output file
	#	- To insert into file1 at the end we simply combine file1 and file2 page files (in numeric order) into an output file			
	#   - To insert copied pages before a specific page in file 1
	#	- 			we first split fil1 into two parts: all pages from 1 up to the page before the selected pagnumber (part1); the remainder of the doc (part2)
	#	- 			then we combine ordered pages from file2 be preceded by (part1) and then followed by (part2): part1 + pages from file2 + part2
	#   - To insert copied pages after a specific page in file 1			
	#	- 			we first split fil1 into two parts: all pages from 1 up to the selected pagnumber (part1); the remainder of the doc (part2)
	#	- 			then we combine ordered pages from file2 be preceded by (part1) and then followed by (part2): part1 + pages from file2 + part2		

	$Global:outcome  = @() # New-Object -TypeName PsCustomObject
	$Global:rangeStrings = [PSCustomObject]@{}
	
	# Check data has been provided necessary to extract pages
	# Check file path and if it exists
	#write-host $Global:WarningMessages.$Global:language.processstartup
    updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.processstartup)"
	if ($Global:selected_insert_sourcefile2) {
		if (exists -path $Global:selected_insert_sourcefile2) { # the source file for the copied content
		    #Write-host $Global:WarningMessages.$Global:language.file2exists -f Yellow
            updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.file2exists)" -Append
		} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file2missing 3
		    #Write-host $Global:WarningMessages.$Global:language.file2missing -f Yellow				
		    #FieldValueMissing	
			return
		}
	} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file2notselected 3
		    #Write-host $Global:WarningMessages.$Global:language.file2notselected -f Yellow				
		    #FieldValueMissing	
			return
	}		
	if ($Global:selected_insert_sourcefile1) { # e.g. the target file for the copied content
		if (exists -path $Global:selected_insert_sourcefile1) {
		    #Write-host $Global:WarningMessages.$Global:language.file1exists -f Yellow
            updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.file1exists)" -Append
		} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file1missing 3
		    #Write-host $Global:WarningMessages.$Global:language.file1missing -f Yellow				
		    #FieldValueMissing	
			return
		}
	} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.file1notselected 3
		    #Write-host $Global:WarningMessages.$Global:language.file1notselected -f Yellow				
		    #FieldValueMissing
			return	
	}
	# check if insert indicates within file 1 but no page has been specified
	if (($WPFInsertLocation_before.Ischecked -or $WPFInsertLocation_after.Ischecked) -and (($WPFFile1PageNo.text).length -eq 0 -or $WPFFile1PageNo.text -notmatch '\d')) {
		ShowMessagepopup $Global:WarningMessages.$Global:language.pageinsertnumbermissing 3
		#Write-host $Global:WarningMessages.$Global:language.pageinsertnumbermissing -f Yellow				
		#FieldValueMissing	
		return		
	}

    if(($WPFFile1PageNo.text).length -gt 0) {
        try {
            $minpagesize = [int]$WPFFile1PageNo.text
        }
        catch {
            $minpagesize = 0
        }
        if($minpagesize -gt $Global:FileDetails['insert_sourcefile1'].filesize) {
        	ShowMessagepopup $Global:WarningMessages.$Global:language.pageinsertnumbertoobig 3
            return
        }
    }

	# Get page ranges and convert to >> inclusive << page ranges (i.e. we invert the selection)
	if (($WPFFile2PageSelection.text).length -gt 0) {
		    #Write-host $Global:WarningMessages.$Global:language.pageselectionpresent -f Yellow
            updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.pageselectionpresent)" -Append
            if (!$WPFCopyAsTyped_AllPages.IsChecked) {
			    # final check no illegal params
                try {
                    CheckIllegalPageOptions $WPFFile2PageSelection.text
                } catch {
        	        ShowMessagepopup $Global:WarningMessages.$Global:language.illegalpageparams 3
		    	    #Write-host $Global:WarningMessages.$Global:language.illegalpageparams -f Yellow		
				    #FieldValueMissing
				    return
                }
			    if (Validate-ValueTooBig $WPFFile2PageSelection.Text 'insert_sourcefile2'){
				    ShowMessagepopup $Global:WarningMessages.$Global:language.pageselectiontolarge 3
				    #FieldValueMissing
				    return				
     		    }	
            }
			#
			# [1] Gather and convert the ranges into a consolidated set of numbers and ranges
			#
			# convertrangetohash $ranges
			$filelength = [int]$Global:FileDetails['insert_sourcefile2'].filesize 
            if (!$WPFCopyAsTyped_AllPages.IsChecked) {
			    $ranges = $WPFFile2PageSelection.text  #'4, 2, 5, 14-12,16-18,20-10,r3-r1,285-290,r1-r4,388-z,z'#,r55,420-440:even,450-470:odd'
            } else {
                $ranges = "1-z"
            }
			$names = @("Copy","Remove")
			
			FinaliseRangeSelectionStrings $ranges $filelength $names 
	} else {
		# Selected to take the whole of file 2
	    #Write-host $Global:WarningMessages.$Global:language.pageselectionAll -f Yellow				
        updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.pageselectionAll)" -Append
        $Global:rangeStrings | Add-Member -MemberType NoteProperty -Name 'Copy' -Value ''
	}	

	#Update job numbers
	$job = ([int]$Global:JobNumbers.copies + 1).ToString().PadLeft(5,'0')
	
	#Check destination is available otherwise use default of my documents
	if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		$outputpath = $Global:DestinationDefault
	} else {
		$outputpath = $Global:Output_path
	}

	# Set default combined name - this will overwrite whatever is there!
	# *FIX* Needs fixing as this is a bit flaky!!!
	if($WPFextractedFileName.length -lt 1) {$WPFextractedFileName.text = $Global:FileDetails['insert_sourcefile1'].basename + '-' + $Global:FileDetails['insert_sourcefile2'].basename}

	# First we need all the ranges selected to copy from file 2
	$joblist = [ordered]@{} # store the actions to execute


    $n1 = ($Global:rangeStrings.Copy) -join "," 
    $n2 = ($Global:rangeStrings.Remove) -join "," 

	if($WPFCopyAsTyped.Ischecked) {
		$n1 = $WPFFile2PageSelection.text
	}

    #Capture log
    StartJobLogging "Copy Pages" $Job
    UpdateLogVars $Global:CopyPagesLog
    vardump $Global:CopyPagesLog
    $global:LastJobOutputfilepath = $outputpath

	if($WPFInsertLocation_start.Ischecked) {
		#Insert at beginning - we only need file 1 and prepend all ranges copied from file 2
		# first get string for ranges (or all) from file 2 - NB "." highlighting file 1 in cmdline string		
		#write-Host 'Prepending pages from file 2 page to file 1...'
        updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.prepending)" -Append
		$Global:Params = '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" --pages ' + '"' + $Global:FileDetails['insert_sourcefile2'].filepath + '" ' + $n1 + ' . -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-prepend.pdf"'		

        #Capture execution params in logfile
        AppendJobEntryToLog 1 

		if($AfterCopy_Remove.Ischecked) { # we will go on to create copy of file 2 with pages removed so dont update job number yet
			ExecutePDFUtility $false 'copies' $Job
		} else {
			ExecutePDFUtility $true	'copies' $Job # last job - show popup of completion.			
		}
	} elseif ($WPFInsertLocation_end.Ischecked) {
		#Insert at end - we only need file 1 and append all ranges copied from file 2
		# first get string for ranges (or all) from file 2 - NB "." highlighting file 1 in cmdline string
		#write-Host 'Appending pages from file 2 page to file 1...'
        updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.appending)" -Append
		$Global:Params = '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" --pages ' + '. "' + $Global:FileDetails['insert_sourcefile2'].filepath + '" ' + $n1 + ' -- "' + $outputpath.trim()  + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-append.pdf"'				

        #Capture execution params in logfile
        AppendJobEntryToLog 1 

		if($AfterCopy_Remove.Ischecked) { # we will go on to create copy of file 2 with pages removed so dont update job number yet
			ExecutePDFUtility $false 'copies' $Job
		} else {
			ExecutePDFUtility $true	'copies' $Job # last job - show popup of completion.			
		}		
	} elseif ($WPFInsertLocation_before.Ischecked -or $WPFInsertLocation_after.Ischecked) {
	
		if((($WPFFile1PageNo.text).length -eq 0) -or ([int]$WPFFile1PageNo.text -lt 2)) {
			ShowMessagepopup $Global:WarningMessages.$Global:language.file1pagenoillegal 3
		   	FieldValueMissing	
			return				
		}
	
		#write-Host 'Extracting file 2 page selections and inserting into file 1...'extractandinsert
        updateStatus "statustext_log" "Insert/Extract: $($Global:WarningMessages.$Global:language.extractandinsert)" -Append

		if($WPFInsertLocation_before.Ischecked) { # set part 1 of file 1 range
			$filebreak = [int]$WPFFile1PageNo.text - 1
			$filebreak2 = [int]$WPFFile1PageNo.text
		}
		
		if($WPFInsertLocation_after.Ischecked) { # set part 1 of file 1 range
			$filebreak = [int]$WPFFile1PageNo.text
			$filebreak2 = [int]$WPFFile1PageNo.text + 1	
		}	

		$part1 = "1-$filebreak"
		$part2 = "$filebreak2-"+ [int]$Global:FileDetails['insert_sourcefile1'].filesize			
		$Global:Params = '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" --pages . ' + $part1 + ' "' + $Global:FileDetails['insert_sourcefile2'].filepath + '" ' + $n1 +  ' . ' + $part2 + ' -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-inserted.pdf"'

        #Capture execution params in logfile
        AppendJobEntryToLog 1 

		if($WPFAfterCopy_Remove.Ischecked) { # we will go on to create copy of file 2 with pages removed so dont update job yet					
			ExecutePDFUtility $false 'copies' $Job
		} else {
			ExecutePDFUtility $true	'copies' $Job # last job - show popup of completion.			
		}
	}	
	
	if($WPFAfterCopy_Remove.Ischecked) { # last action if checked = Create copy of file 2 with pages removed
		$Global:Params = '"' + $Global:FileDetails['insert_sourcefile2'].filepath + '" --pages ' + '"' + $Global:FileDetails['insert_sourcefile2'].filepath + '" ' + $n2 + ' -- "' + $outputpath.trim() + "\" + $WPFextractedFileName.text + '-' + $job.trim() + '-removed.pdf"'
		#write-Host $Global:Params

        #Capture execution params in logfile
        AppendJobEntryToLog 2
	
		ExecutePDFUtility $true	'copies' $Job # last job - show popup of completion.
	}
    Stopjoblogging
}

#----------------------  Insert, Copy, Remove Functions

#----------------------  Merge Functions
Function Get-MergeFolderFiles {
  [cmdletbinding()]
  Param(
    [parameter(Position = 0)]
    [ValidateNotNullOrEmpty()]
    [ValidateScript({ Test-Path $_ })]
    [string]$Path = ".",
    [ValidateNotNullOrEmpty()]
    [string]$Filter = "*.pdf",
    [switch]$Recurse,
    [switch]$Desc,
    [switch]$ByDate,
    [switch]$ByBaseName

  )
  $Allfiles = @{}

  updateStatus "statustext_log" "Multifile Merge: $($Global:WarningMessages.$Global:language.processstartup)"

  #Write-Verbose "Starting $($myinvocation.MyCommand)"
  #Write-Verbose "Using these PSBoundParameters"
  #$PSBoundParameters | Out-String | Write-Verbose
  #Write-Verbose "Getting stats for files in $path"

  updateStatus "statustext_log" "Multifile Merge: $($Global:WarningMessages.$Global:language.multimergestats) $path"
  
  $PSBoundParameters.Add("File",$True)

  if (-Not ($PSBoundParameters.ContainsKey("Filter"))) {
    #add the parameter default
    $PSBoundParameters.Add("Filter",$Filter)
  }
  
  $PSBoundParameters.Remove("Desc")
  $PSBoundParameters.Remove("ByDate")
  $PSBoundParameters.Remove("ByBaseName")

  $stats = Get-ChildItem @psboundparameters | ? { ! $_.PSIsContainer } | Measure-Object -Property Length -Sum -Average

  if($Desc) {
    if($ByDate) {
        $thefiles = Get-ChildItem @psboundparameters | sort-object lastwritetime -descending #| Measure-Object -Property Length -Sum -Average
    } else {
        if($ByBaseName) {
            $thefiles = Get-ChildItem @psboundparameters | sort-object basename -descending #| Measure-Object -Property Length -Sum -Average
        } else {
            $thefiles = Get-ChildItem @psboundparameters | sort-object -descending #| Measure-Object -Property Length -Sum -Average
        }
    }
  } else {
    if($ByDate) {
        $thefiles = Get-ChildItem @psboundparameters | sort-object lastwritetime #| Measure-Object -Property Length -Sum -Average
    } else {
        if($ByBaseName) {
            $thefiles = Get-ChildItem @psboundparameters | sort-object basename #| Measure-Object -Property Length -Sum -Average
        } else {
            $thefiles = Get-ChildItem @psboundparameters #| Measure-Object -Property Length -Sum -Average
        }
    }
  }

  <#Write-Verbose "Found $($stats.count) files"
  #write a custom object to the pipeline
  [pscustomobject]@{
    Path      = $Path
    Filter    = $filter
    Files     = $stats.count
    TotalKB   = [math]::round($stats.sum / 1KB, 2)
    AverageKB = [math]::round($stats.average / 1KB, 2)
    Date      = (Get-Date).ToShortDateString()
  }
  Write-Verbose "Ending $($myinvocation.MyCommand)"
  #>

  $Allfiles.add("number",$stats.count)
  $Allfiles.add("files",$thefiles)
  return $Allfiles
}
[System.Windows.RoutedEventHandler]$Script:MergeFileLeave = {
    param($sender, $e)
    $opt = $sender.name.Substring($sender.name.length-1)
    ValidateFilePath $sender.name $sender.text
	SetRadioButtons
}
[System.Windows.RoutedEventHandler]$Script:SelectMergeFile = {
    param($sender, $e)
    $opt = $sender.name.Substring($sender.name.length-1)
    FileDetails -fileid "mergefile$opt" -sizeboxnumber ([int]$opt + 1) -warningnumber ([int]$opt + 4) #(get-variable "WPFmergefile$opt" -valueOnly).Text ([int]$opt + 1)
    $x = GetFileFolder
    #$x = File $Global:Source_path
	if(assertpath $x) {
	    (get-variable "WPFmergefile$opt" -valueOnly).Text = $x
        Set-Variable -Name "Selected_mergeFile$opt" -Value $x -Scope Global
        FileDetails -fileid "mergefile$opt" -filepath (get-variable "WPFmergefile$opt" -valueOnly).Text -update
        $IsItOk = pagesinfo "mergefile$opt"
        if(!$IsItOk) {
            return
        }
	    SetRadioButtons
	} else {
        FileDetails -fileid "mergefile$opt" -clean
    }
}
[System.Windows.RoutedEventHandler]$Script:MergeOrderCheck = {
  param($sender, $eventArgs)
  $callingitem = $sender.Name
  $okvalues = 1,2,4,8,16
	switch -Regex ($callingitem) {	
	    'RB[1-5]1' { 
			$binValue = [int]$WPFRB11.Ischecked -bor 
	           ([int]$WPFRB21.Ischecked -shl 1) -bor 
	           ([int]$WPFRB31.Ischecked -shl 2) -bor
	           ([int]$WPFRB41.Ischecked -shl 3) -bor
	           ([int]$WPFRB51.Ischecked -shl 4)
		}
	    'RB[1-5]2' { 
			$binValue = [int]$WPFRB12.Ischecked -bor 
	           ([int]$WPFRB22.Ischecked -shl 1) -bor 
	           ([int]$WPFRB32.Ischecked -shl 2) -bor
	           ([int]$WPFRB42.Ischecked -shl 3) -bor
	           ([int]$WPFRB52.Ischecked -shl 4)	   
		}
		'RB[1-5]3' {
			$binValue = [int]$WPFRB13.Ischecked -bor 
	           ([int]$WPFRB23.Ischecked -shl 1) -bor 
	           ([int]$WPFRB33.Ischecked -shl 2) -bor
	           ([int]$WPFRB43.Ischecked -shl 3) -bor
	           ([int]$WPFRB53.Ischecked -shl 4)			   
		}
		'RB[1-5]4' { 
			$binValue = [int]$WPFRB14.Ischecked -bor 
	           ([int]$WPFRB24.Ischecked -shl 1) -bor 
	           ([int]$WPFRB34.Ischecked -shl 2) -bor
	           ([int]$WPFRB44.Ischecked -shl 3) -bor
	           ([int]$WPFRB54.Ischecked -shl 4)		   
		}
		'RB[1-5]5' { 
			$binValue = [int]$WPFRB15.Ischecked -bor 
	           ([int]$WPFRB25.Ischecked -shl 1) -bor 
	           ([int]$WPFRB35.Ischecked -shl 2) -bor
	           ([int]$WPFRB45.Ischecked -shl 3) -bor
	           ([int]$WPFRB55.Ischecked -shl 4)			   
		}	
	    Default { $binValue = 0 }
	}
	if ($okvalues -notcontains $binValue) {
	    $WPForderwarning.visibility = "visible"
	} else {
	    $WPForderwarning.visibility = "hidden"
	}
}
[System.Windows.RoutedEventHandler]$Script:MergeTheFiles = {
	# Merging pages - we simply append the files in order into a final outputfile
	# Check data has been provided necessary to extract pages
	# Check file path for all indicated merge files and if it (still) exists
	
    #Check we have a clean order first:
    	

    $Mergefileordertracking = "" # defined here so the logs used for both options dont error out...
    $SelectedFiles = "" # defined here so the logs used for both options dont error out...
    if(!($WPFmergefolderfiles.IsChecked)) { # normal merge options
        if($WPForderwarning.visibility -eq "visible") {
    		    ShowMessagepopup $Global:WarningMessages.$Global:language.mergefileorderproblem 3
                return
        }
	    $selectedfiles = (($WPFmergefile1.text).length -gt 0),(($WPFmergefile2.text).length -gt 0), (($WPFmergefile3.text).length -gt 0), (($WPFmergefile4.text).length -gt 0), (($WPFmergefile5.text).length -gt 0)
        if (($selectedfiles | where { $_ } | measure-object).count -gt 1) {

	        #gather all filepaths from all 5 potential merge files
			
	        $row1 = ($WPFRB11.Ischecked, $WPFRB21.Ischecked, $WPFRB31.Ischecked, $WPFRB41.Ischecked, $WPFRB51.Ischecked)
	        $row2 = ($WPFRB12.Ischecked, $WPFRB22.Ischecked, $WPFRB32.Ischecked, $WPFRB42.Ischecked, $WPFRB52.Ischecked)
	        $row3 = ($WPFRB13.Ischecked, $WPFRB23.Ischecked, $WPFRB33.Ischecked, $WPFRB43.Ischecked, $WPFRB53.Ischecked)
	        $row4 = ($WPFRB14.Ischecked, $WPFRB24.Ischecked, $WPFRB34.Ischecked, $WPFRB44.Ischecked, $WPFRB54.Ischecked)
	        $row5 = ($WPFRB15.Ischecked, $WPFRB25.Ischecked, $WPFRB35.Ischecked, $WPFRB45.Ischecked, $WPFRB55.Ischecked)
	        $order = (-1,1,2,3,4,5) # -1 indicates all $false
	        $fileorder = [ordered]@{mergefile1=$order[$row1.IndexOf($true)+1]; mergefile2=$order[$row2.IndexOf($true)+1]; mergefile3=$order[$row3.IndexOf($true)+1]; mergefile4=$order[$row4.IndexOf($true)+1]; mergefile5=$order[$row5.IndexOf($true)+1]}
	        $filtered = [ordered]@{}; foreach ($pair in $fileorder.GetEnumerator()) { $filtered.add($pair.Key,$pair.Value) } # clone the ordered hashtable so we can filter it
	        # remove all items with -1 (no file selected)
	        $fileorder.keys | ?{$fileorder[$_] -le 0} | %{$filtered.Remove($_)} # return files selected in the chosen filemerge order
	        #$Global:Params = '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" --pages ' + '"' + $Global:FileDetails['insert_sourcefile1'].filepath + '" '						
	
	        $joblist = [ordered]@{} # store the actions to execute
	        $Mergefiles = [ordered]@{} # list of file paths in order	
	        #write-Host 'Building merge order instruction for the selected files...'
            updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.buildmerge)"

	        #Update job numbers
	        $job = ([int]$Global:JobNumbers.merges + 1).ToString().PadLeft(5,'0')

	        #Check destination is available otherwise use default of 'my documents'
	        if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		        $outputpath = $Global:DestinationDefault
	        } else {
		        $outputpath = $Global:Output_path
	        }	
	
	        $i=0
	        foreach ($item in $filtered.GetEnumerator() | Sort Value) {
		        if($i -eq 0) {
			        $jobstring = '"' + $Global:FileDetails[$item.Name].filepath + '" --pages ' + '. '	
			        $jobpoststring = ' -- "' + $outputpath.trim() + "\" + $Global:FileDetails[$item.Name].basename + '-' + $job.trim() + '-merged.pdf"'
			        $Mergefiles.add($i,$Global:FileDetails[$item.Name].filepath)			
                    $Mergefileordertracking = $item.Name
			        $i++
		        } else {
			        $jobstring += '"' + $Global:FileDetails[$item.Name].filepath + '" '
			        $Mergefiles.add($i,$Global:FileDetails[$item.Name].filepath)
                    $Mergefileordertracking = $Mergefileordertracking, $item.Name -join ","
			        $i++			
		        }

	        }
	        $jobstring += $jobpoststring 
	        $joblist.Add('Merge',$jobstring)		

	        # Check data has been provided necessary to extract pages
	        # Check file paths and if it exists

	        #write-host $Global:WarningMessages.$Global:language.processstartup
            updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.processstartup)" -Append
	        $count = 0

	        $Mergefiles.GetEnumerator() | Sort-Object -Property Key | ForEach-Object {
	            $path = $($_.Value)
	            $file = $($_.Key)
	
	            if ($path.Length -gt 1) {
			        # Check file exists
			        if (exists -path $path) { # the source file path
				        $count++
			            #Write-host "File $count check: " $Global:WarningMessages.$Global:language.mergefileexists -f Yellow
                        $msg = $Global:WarningMessages.$Global:language.mergefileexists
                        updateStatus "statustext_log" "Merge: File $count check: $msg" -Append
			        } else {
			            #Write-host "File $count check: " $Global:WarningMessages.$Global:language.mergefilemissing -f Yellow
                        $msg = $Global:WarningMessages.$Global:language.mergefilemissing
                        updateStatus "statustext_log" "Merge: File $count check: $msg" -Append
			        }  
		        }
            }
		
	        # Run the job
	        $Global:Params = $joblist.Merge

            #Capture log
            StartJobLogging "Merge Pages" $Job
            UpdateLogVars $Global:MergePagesLog
            vardump $Global:MergePagesLog
            $global:LastJobOutputfilepath = $outputpath

            #Capture execution params in logfile
            AppendJobEntryToLog 1 

	        ExecutePDFUtility $true	'merges' $Job # last job - show popup of completion.
            StopJoblogging

        } else {
    	    ShowMessagepopup $Global:WarningMessages.$Global:language.nomergefiles 3	
        }
	    return
    } else { #Multi folder merge option
        # to do this we gather all the files from either the folder or folder and subfolders
        # we do this either sorted by date or name
        updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.processstartup)" -Append

	    if ($Global:multimergefolderpath) {
		    if (exists -Path $Global:multimergefolderpath) {
		        #Write-host $Global:WarningMessages.$Global:language.file1exists -f Yellow
                updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.mergefolderselected)" -Append
		    } else {
		        ShowMessagepopup $Global:WarningMessages.$Global:language.mergefoldermissing 3
		        #Write-host $Global:WarningMessages.$Global:language.file1missing -f Yellow				
		        #FieldValueMissing	
			    return
		    }
	    } else {
		        ShowMessagepopup $Global:WarningMessages.$Global:language.mergefoldermissing 3
		        #Write-host $Global:WarningMessages.$Global:language.file1notselected -f Yellow				
		        #FieldValueMissing
			    return	
	    }        
        $AllmergeFiles = @{}

        if($WPFmergeincludesubfolders.IsChecked) {
            if($WPFmergereverseorder.IsChecked) {
                if($WPFmergebydate.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -Bydate -Recurse -verbose
                } elseif ($WPFmergebyname.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -ByBasename -Recurse
                } else {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -Recurse  -verbose
                }
            } else {
                if($WPFmergebydate.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Bydate -Recurse -verbose
                } elseif ($WPFmergebyname.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -ByBasename -Recurse  -verbose
                } else {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Recurse  -verbose
                }
            }
        } else {
            if($WPFmergereverseorder.IsChecked) {
                if($WPFmergebydate.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -Bydate -verbose
                } elseif ($WPFmergebyname.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -ByBasename -verbose
                } else {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Desc -verbose
                }
            } else {
                if($WPFmergebydate.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -Bydate -verbose
                } elseif ($WPFmergebyname.IsChecked) {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -ByBasename -verbose
                } else {
                    $AllmergeFiles = Get-MergeFolderFiles $Global:Multimergefolderpath -verbose
                }
            }
        }
        if([int]$AllmergeFiles.number -gt 150) {
        		ShowMessagepopup $Global:WarningMessages.$Global:language.toomanymergefiles 3
			    return     
        }
        $joblist = [ordered]@{} # store the actions to execute
	    #write-Host 'Building merge order instruction for the selected files...'
        updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.buildmerge)" -Append

	    #Update job numbers
	    $job = ([int]$Global:JobNumbers.merges + 1).ToString().PadLeft(5,'0')

        #Check destination is available otherwise use default of 'my documents'
	    if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		    $outputpath = $Global:DestinationDefault
	    } else {
		    $outputpath = $Global:Output_path
	    }
        # Get merge file name

        # So we now take all the files and create the jobs to execute
        updateStatus "statustext_log" "Merge: $($Global:WarningMessages.$Global:language.buildmerge)" -Append

        #Total number of files $Allfiles.number
        $i=0
        $files = $AllMergefiles.files
        $files.GetEnumerator() | foreach-object {

	        if($i -eq 0) {
                if (test-path "$outputpath\MultifileMergeInterim.pdf") {
                    Remove-Item -Path "$outputpath\MultifileMergeInterim.pdf" 
                }
                Copy-Item -Path $_.fullname -Destination $outputpath -PassThru | Rename-Item -NewName "MultifileMergeInterim.pdf"

                ### Second approach - all in one line!
    		    $jobstring = '"' + $outputpath.trim() + '\MultifileMergeInterim.pdf" --pages ' # + '. "' + $_.fullname + '" -- -replace-input'	

                # ensure the multi-merge interim file is kept locally
                #get-childitem $env:userprofile'\OneDrive' -Force -File -Recurse |
                get-childitem "$outputpath\MultifileMergeInterim.pdf" -Force -File |
                foreach {
                    attrib.exe $_.fullname +P /s # make 'always available' = stop onedrive synching before updating
                }

		        $i++
            } else {
                ### First approach - separate merged with target file and then updated
		        #$jobstring = '"' + $outputpath.trim() + '\MultifileMergeInterim.pdf" --pages ' + '. "' + $_.fullname + '" -- -replace-input'	
	            #$joblist.Add("$i",$jobstring)	
		        #$i++

                ### Second approach - all in one line!
		        $jobstring += '. "' + $_.fullname + '" '
	        }
        }
        
        ### Second approach - all in one line!        
        $jobstring += ' -- -replace-input'
        $joblist.Add("$i",$jobstring)	

        $i=0
        $numberstext = 'merges'
        #Capture log
        StartJobLogging "Multi File Merge actions" $Job
        UpdateLogVars $Global:MergePagesLog
        vardump $Global:MergePagesLog
        $global:LastJobOutputfilepath = $outputpath

	    $joblist.GetEnumerator() | ForEach-Object {	
    	    $Global:Params = $($_.Value)
		    $i++

            #Capture execution params in logfile
            AppendJobEntryToLog $i

		    if($i -lt $joblist.count) {
			    ExecutePDFUtility $false $numberstext $Job # multiple jobs - surpress popup until the last one
		    } else {
			    ExecutePDFUtility $true	$numberstext $Job # last job - show popup of completion.
		    }
	    }
	    $Totalfilesmerged = ([int]$AllMergefiles.number).ToString().PadLeft(5,'0')
        rename-item -Path "$outputpath\MultifileMergeInterim.pdf" "$outputpath\MultifileMerge-$job-with-$Totalfilesmerged-files-merged.pdf" -force
        StopJobLogging
    }
}
[System.Windows.RoutedEventHandler]$Script:Mergefolderoffiles = {
    param ($sender,$e)

    if($WPFMergefolderfiles.IsChecked) {
        $WPFmergegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "mergetag1"
            } | foreach {
                $_.Isenabled = $false
            }
        UnCheckRadioButtons # unchecks them all
        EnableDisableRadioButtons # disables them all
        # Clean any selected merge files 
        $WPFmergegrid.Children | Where {
             $_ -is [System.Windows.Controls.Primitives.TextBoxBase] -AND ($_.tag.length -gt 0 -AND $_.tag -match "mergetag1") #-AND $_.name.substring(0,8) -eq "mergefile"
        } | foreach {
            #write-host $_.name
            $thefile = $_.name
            $opt = $_.name.Substring($_.name.length-1)
            $_.text = ""
            FileDetails -fileid "$thefile" -clean
        }

        $WPFmergegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "mergetag2"
            } | foreach {
                $_.Isenabled = $true
            }
    } else {
        $WPFmergegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "mergetag1"
            } | foreach {
                $_.Isenabled = $true
            }
        UnCheckRadioButtons # unchecks them all
        EnableDisableRadioButtons # disables them all

        #Initialise array of mergefiles.
        $WPFmergegrid.Children | Where {
             $_ -is [System.Windows.Controls.Primitives.TextBoxBase] -AND ($_.tag.length -gt 0 -AND $_.tag -match "mergetag1") #-AND $_.name.substring(0,8) -eq "mergefile"
        } | foreach {
            #write-host $_.name
            $thefile = $_.name
            $opt = $_.name.Substring($_.name.length-1)
            FileDetails -fileid "$thefile" -filepath "" -sizeboxnumber ([int]$opt + 1) -warningnumber ([int]$opt + 1) -update
        }

            
        #Clean any selected merge folder
        FileDetails -fileid "multimergefolderpath" -filepath "" -warningnumber 15 -update

        $WPFmergegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "mergetag2"
            } | foreach {
                $_.Isenabled = $false
            }
    }
}
[System.Windows.RoutedEventHandler]$Script:Selectmergemultifolder = {
    param ($sender,$e)
    $selectwhichfolder = $sender.name
	FileDetails -fileid "multimergefolderpath" -warningnumber 16 # (get-variable "WPFmultimergefolderpath" -valueOnly).Text 15 # Store folder info.
    $x = GetFilefolder -IsFolder
	#$x = Folder $Global:Source_path
	if(assertpath $x) {
        if($x -eq $Global:output_path) {
            ShowMessagepopup $Global:WarningMessages.$Global:language.mergefolderselectionfault 1
            return
        }
	    if(assertpath $x) {
            (get-variable "WPFmultimergefolderpath" -valueOnly).Text = $x
            Set-Variable -Name "multimergefolderpath" -Value $x -Scope Global
	        FileDetails -fileid "multimergefolderpath" -filepath (get-variable "WPFmultimergefolderpath" -valueOnly).Text -update
	    }
	} else {
        FileDetails -fileid 'multimergefolderpath' -clean
    }
}
#----------------------  Merge Functions

#----------------------  Rotate Functions
[System.Windows.RoutedEventHandler]$Script:SelectRotatefile = {
	FileDetails -fileid 'rotatefilepath' -sizeboxnumber 7 -warningnumber 10 # $WPFrotatefilepath.Text 7 # Store file info. the 0 is the pages number box index
    $x = Getfilefolder
	#$x = File $Global:Source_path
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFrotatefilepath.Text = $x
		$Global:selected_rotatefilepath = $x
		FileDetails -fileid 'rotatefilepath' -filepath $WPFrotatefilepath.Text -update
		$IsItOk = pagesinfo 'rotatefilepath'
        if(!$IsItOk) {
            return
        }
		$WPFmaximumnumbersrotate.text = $Global:FileDetails['rotatefilepath'].filesize	# Show max to seelct from 		
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename 
	} else {
        FileDetails -fileid 'rotatefilepath' -clean
    }
}
[System.Windows.RoutedEventHandler]$Script:RotateAllPages  = {
	If($WPFRotateDocument.Ischecked) {
		$WPFRotatePageSelection.text = ""
	}
}
[System.Windows.RoutedEventHandler]$Script:RotatePages  = {

	# Rotating - we simply take the list of pages presented and then rotate them all based on the angle chosen
	# Check data has been provided necessary to rotate pages
	# Check file path for the selected file and if it (still) exists
	# Rotate the pages
	
	# Check data has been provided necessary to extract pages
	# Check file path and if it exists
	#write-host $Global:WarningMessages.$Global:language.processstartup
    updateStatus "statustext_log" "Rotate: $($Global:WarningMessages.$Global:language.processstartup)"
	if ($Global:selected_rotatefilepath) {
		if (exists -path $Global:selected_rotatefilepath) { # the source file for the copied content
		    #Write-host $Global:WarningMessages.$Global:language.rotatefileexists -f Yellow
            updateStatus "statustext_log" "Rotate: $($Global:WarningMessages.$Global:language.rotatefileexists)" -Append
		} else {
        	ShowMessagepopup $Global:WarningMessages.$Global:language.rotatefilemissing 3
		    #Write-host $Global:WarningMessages.$Global:language.rotatefilemissing -f Yellow				
		    #FieldValueMissing	
			return
		}
	} else {
        	ShowMessagepopup $Global:WarningMessages.$Global:language.rotatefilenotselected 3
		    #Write-host $Global:WarningMessages.$Global:language.rotatefilenotselected -f Yellow				
		    #FieldValueMissing	
			return
	}	
	
	if ($WPFRotateValue.Selecteditem -eq $null) {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.rotateanglemissing 3
		    #FieldValueMissing	
			return	
	}
		
	if (Validate-ValueTooBig $WPFRotatePageSelection.Text 'rotatefilepath'){
		ShowMessagepopup $Global:WarningMessages.$Global:language.pageselectiontolarge 3
		# FieldValueMissing
		return				
    }

	$Global:outcome  = @() # New-Object -TypeName PsCustomObject
	$Global:rangeStrings = [PSCustomObject]@{}	
	$joblist = [ordered]@{} # store the actions to execute	


<#
if (($WPFFile1PageSelection.text).length -gt 0) {
		    #Write-host $Global:WarningMessages.$Global:language.pageselectionpresent -f Yellow
            updateStatus "statustext_insertcopy" $Global:WarningMessages.$Global:language.pageselectionpresent
			# final check no illegal params
            try {
                CheckIllegalPageOptions $WPFFile1PageSelection.text
            } catch {
		        ShowMessage $Global:WarningMessages.$Global:language.illegalpageparams 48
		    	#Write-host $Global:WarningMessages.$Global:language.illegalpageparams -f Yellow		
				#FieldValueMissing
				return
            }
			if (Validate-ValueTooBig $WPFFile1PageSelection.Text 'insert_sourcefile1'){
				ShowMessage $Global:WarningMessages.$Global:language.pageselectiontolarge 48
				#FieldValueMissing
				return				
     		}	
#>



	if (($WPFRotatePageSelection.text).length -gt 0) {
		
        updateStatus "statustext_log" "Rotate: $($Global:WarningMessages.$Global:language.pageselectionpresent)" -Append
		# final check no illegal params
        try {
            CheckIllegalPageOptions $WPFRotatePageSelection.text
        } catch {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.illegalpageparams 3
		    #Write-host $Global:WarningMessages.$Global:language.illegalpageparams -f Yellow		
			#FieldValueMissing
			return
        }
        #
		# [1] Gather and convert the ranges into a consolidated set of numbers and ranges
		#
		# convertrangetohash $ranges
		$filelength = [int]$Global:FileDetails['rotatefilepath'].filesize 
		$ranges = $WPFRotatePageSelection.text  #'4, 2, 5, 14-12,16-18,20-10,r3-r1,285-290,r1-r4,388-z,z'#,r55,420-440:even,450-470:odd'
		
		$Global:outcome  = @() # New-Object -TypeName PsCustomObject
		$Global:rangeStrings = [PSCustomObject]@{}
		$names = @("Rotate","Unused")
		
		FinaliseRangeSelectionStrings $ranges $filelength $names
	} else {
	
		if ($WPFRotateDocument.Ischecked -eq $false) {
			ShowMessagepopup $Global:WarningMessages.$Global:language.rotatepageselectionmissing 3
		    #Write-host $Global:WarningMessages.$Global:language.pageselectionAll -f Yellow				
			#FieldValueMissing	
			return
		}
		$filelength = [int]$Global:FileDetails['rotatefilepath'].filesize 
		$ranges = "0-z"  #'4, 2, 5, 14-12,16-18,20-10,r3-r1,285-290,r1-r4,388-z,z'#,r55,420-440:even,450-470:odd'
		
		$Global:outcome  = @() # New-Object -TypeName PsCustomObject
		$Global:rangeStrings = [PSCustomObject]@{}
		$names = @("Rotate","Unused")
		
		FinaliseRangeSelectionStrings $ranges $filelength $names

	}	
	#Update job numbers
	$job = ([int]$Global:JobNumbers.rotates + 1).ToString().PadLeft(5,'0')	

    $n1 = ($Global:rangeStrings.Rotate) -join "," 

	#Check destination is available otherwise use default of 'my documents'
	if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		$outputpath = $Global:DestinationDefault
	} else {
		$outputpath = $Global:Output_path
	}	

	$WPFrotatedFileName = $Global:FileDetails['rotatefilepath'].basename
	
	If($WPFRotateDocument.Ischecked) {
		$jobstring = '"' + $Global:FileDetails['rotatefilepath'].filepath + '" "' + $outputpath.trim() + "\" + $WPFrotatedFileName.trim() + '-' + $job.trim() + '-rotated.pdf" --rotate=' + $WPFRotateValue.Selecteditem.Content
	} else {
		$jobstring = '"' + $Global:FileDetails['rotatefilepath'].filepath + '" "' + $outputpath.trim() + "\" + $WPFrotatedFileName.trim() + '-' + $job.trim() + '-rotated.pdf" --rotate=' + $WPFRotateValue.Selecteditem.Content + ':' + $n1
	}
	$joblist.Add('Rotate',$jobstring)	

	# Run the job
	$Global:Params = $joblist.Rotate

    # last modified date
    $lmd = GetSetLastModifiedDate $Global:FileDetails['rotatefilepath'].filepath -get

    #Capture log
    StartJobLogging "Rotate Pages" $Job
    UpdateLogVars $Global:RotatePagesLog
    vardump $Global:RotatePagesLog
    $global:LastJobOutputfilepath = $outputpath

    #Capture execution params in logfile
    AppendJobEntryToLog 1

	ExecutePDFUtility $true	'rotates' $job

    #set lmd
    if($Global:KeepLastModifiedDate) {
        $tr = @{}
        $rt = $outputpath.trim() + '\' + $WPFrotatedFileName.trim() + '-' + $job.trim() + '-rotated.pdf'
        $filedateinfo = ($rt,$lmd)
        $tr.add(1,$filedateinfo)
        GetSetLastModifiedDate -filedetails $tr        
    }
    StopJobLogging

	return	
	
}
#----------------------  Rotate Functions

#----------------------  Overlay/Underlay Functions
[System.Windows.RoutedEventHandler]$Script:SelectOverlayFile = {
	FileDetails -fileid 'overlayfilepath' -sizeboxnumber 8 -warningnumber 11 # $WPFoverlayfilepath.Text 8 # Store file info. the 0 is the pages number box index
    $x = GetFilefolder
	#$x = File $Global:Source_path
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFoverlayfilepath.Text = $x
		$Global:selected_overlayfilepath = $x
		FileDetails -fileid 'overlayfilepath' -filepath $WPFoverlayfilepath.Text -update
		$IsItOk = pagesinfo 'overlayfilepath'
        if(!$IsItOk) {
            return
        }
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename 
	} else {
        FileDetails -fileid 'overlayfilepath' -clean
    }
}
<#
[System.Windows.RoutedEventHandler]$Script:ViewOverlayFile = {
	if(assertpath($Global:selected_overlayfilepath)) {
		Invoke-Item $Global:selected_overlayfilepath
	} else {
		showmessage $Global:WarningMessages.$Global:language.overlayfilemissing 48
	}	
}
#>
[System.Windows.RoutedEventHandler]$Script:OverUnderLays = {

	# Rotating - we simply take the list of pages presented and then rotate them all based on the angle chosen
	# Check data has been provided necessary to rotate pages
	# Check file path for the selected file and if it (still) exists
	# Rotate the pages
	
	# Check data has been provided necessary to extract pages
	# Check file path and if it exists
	
	$watermarks = [ordered]@{}
	$watermarks.add('OverlayRadioDraft',$Global:ScriptPath + '\templates\DRAFT.pdf')
	$watermarks.add('OverlayRadioReview',$Global:ScriptPath + '\templates\FOR-REVIEW.pdf')	
	$watermarks.add('OverlayRadioFinal',$Global:ScriptPath + '\templates\FINAL.pdf')	
	$watermarks.add('OverlayRadioArchived',$Global:ScriptPath + '\templates\ARCHIVED.pdf')	
	$watermarks.add('OverlayRadioConfidential',$Global:ScriptPath + '\templates\CONFIDENTIAL.pdf')	
	$watermarks.add('OverlayRadioMostconfidential',$Global:ScriptPath + '\templates\MOST-CONFIDENTIAL.pdf')		
	$watermarks.add('OverlayRadioDontCopy',$Global:ScriptPath + '\templates\DONT-COPY.pdf')						
	$watermarks.add('OverlayRadioDestroy',$Global:ScriptPath + '\templates\DESTROY.pdf')	
	$watermarks.add('OverlayPPTDraft',$Global:ScriptPath + '\templates\PPT-DRAFT.pdf')		
	$watermarks.add('OverlayPPTReview',$Global:ScriptPath + '\templates\PPT-REVIEW.pdf')		
	$watermarks.add('OverlayPPTFinal',$Global:ScriptPath + '\templates\PPT-FINAL.pdf')				
	$watermarks.add('OverlayPPTDestroy',$Global:ScriptPath + '\templates\PPT-DESTROY.pdf')
	
	$options = [ordered]@{}						
	$options.add('Overlayoption','--overlay')
	$options.add('Underlayoption','--underlay')	
	
	#write-host $Global:WarningMessages.$Global:language.processstartup
    updateStatus "statustext_log" "Watermarks: $($Global:WarningMessages.$Global:language.processstartup)"
	if ($Global:selected_overlayfilepath) {
		if (exists -path $Global:selected_overlayfilepath) { # the source file for the copied content
		    #Write-host $Global:WarningMessages.$Global:language.overlayfileexists -f Yellow
            updateStatus "statustext_log" "Watermarks: $($Global:WarningMessages.$Global:language.overlayfileexists)" -Append
		} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.overlayfilemissing 3
		    #Write-host $Global:WarningMessages.$Global:language.overlayfilemissing -f Yellow				
		    #FieldValueMissing	
			return
		}
	} else {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.overlayfilenotselected 3
		    #Write-host $Global:WarningMessages.$Global:language.overlayfilenotselected -f Yellow				
		    #FieldValueMissing	
			return
	}	
	
    $ClickedOption = $WPFwatermarkgrid.Children | Where {
        $_ -is [System.Windows.Controls.RadioButton] -AND $_.groupname -eq "groupbox10" -AND $_.IsChecked }
    $ClickedBackground = $WPFwatermarkgrid.Children | Where {
        $_ -is [System.Windows.Controls.RadioButton] -AND $_.groupname -eq "groupbox11" -AND $_.IsChecked }
	
	if(($ClickedOption -eq $null) -or ($ClickedBackground -eq $null)) {
		ShowMessagepopup $Global:WarningMessages.$Global:language.watermarkoptionmissing 3
        return
	}	
		
    $Layoptionchosen = $options[$ClickedOption.name]
    $watermarkfile = $watermarks[$ClickedBackground.name]

#	$layoptions = ($WPFOverlayOption.Ischecked, $WPFUnderlayoption.Ischecked)
#	$background = ($WPFOverlayRadioDraft.IsChecked, $WPFOverlayRadioReview.IsChecked, $WPFOverlayRadioFinal.IsChecked, $WPFOverlayRadioArchived.IsChecked,$WPFOverlayRadioConfidential.IsChecked,$WPFOverlayRadioMostconfidential.IsChecked,$WPFOverlayRadioDontCopy.IsChecked,$WPFOverlayRadioDestroy.IsChecked,$WPFOverlayPPTDraft.IsChecked,$WPFOverlayPPTReview.IsChecked,$WPFOverlayPPTFinal.IsChecked,$WPFOverlayPPTDestroy.IsChecked)
#	$Layoptionchosen = $options[@($options.keys)[$layoptions.IndexOf($true)]]
#	$watermarkfile = $watermarks[@($watermarks.keys)[$background.IndexOf($true)]]

	# Get the identified watermark file
	
	$joblist = [ordered]@{} # store the actions to execute	

	#Update job numbers
	$job = ([int]$Global:JobNumbers.watermarks + 1).ToString().PadLeft(5,'0')	

	#Check destination is available otherwise use default of 'my documents'
	if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		$outputpath = $Global:DestinationDefault
	} else {
		$outputpath = $Global:Output_path
	}		
	
	$outputfilename = $Global:FileDetails['overlayfilepath'].basename	
	$jobstring = '"' + $Global:FileDetails['overlayfilepath'].filepath + '" '+ $Layoptionchosen + ' "' + $watermarkfile + '" --from= --repeat=1 -- "' + $outputpath.trim() + '\' + $outputfilename.trim() + '-' + $job.trim() + '-watermarked.pdf"'
	$joblist.Add('Watermark',$jobstring)	

    $fullwatermarkedoutputfilename = $outputpath.trim() + '\' + $outputfilename.trim() + '-' + $job.trim() + '-watermarked.pdf'

	# Run the job
	$Global:Params = $joblist.Watermark


    #Capture log
    StartJobLogging "Watermark Pages" $Job
    UpdateLogVars $Global:WatermarkPagesLog
    vardump $Global:WatermarkPagesLog
    $global:LastJobOutputfilepath = $outputpath

    #Capture execution params in logfile
    AppendJobEntryToLog 1

	ExecutePDFUtility $true	'watermarks' $job	
    StopJobLogging

	return	

}
#----------------------  Overlay/Underlay Functions

#----------------------  Multi-file Functions
[System.Windows.RoutedEventHandler]$Script:Selectmultifolder = {
    param ($sender,$e)
    $selectwhichfolder = ($sender.name).substring(0,($sender.name).length - 6) + 'path'
    switch ($selectwhichfolder) {
        'multifilefolderpath' {$warnnum = 12 }
        'multifilefolderoutputpath' {$warnnum = 13 }
    }
	FileDetails -fileid "$selectwhichfolder" -warningnumber $warnnum # (get-variable "WPF$selectwhichfolder" -valueOnly).Text $boxnum  # Store folder info.
    $x = GetFileFolder -IsFolder
	#$x = Folder $Global:Source_path
	#start-Sleep -m 20
	if(assertpath $x) {
        (get-variable "WPF$selectwhichfolder" -valueOnly).Text = $x
        Set-Variable -Name "$selectwhichfolder" -Value $x -Scope Global
	    FileDetails -fileid "$selectwhichfolder" -filepath (get-variable "WPF$selectwhichfolder" -valueOnly).Text -update
	} else {
        FileDetails -fileid "$selectwhichfolder" -clean
    }
    CanIEnableMultiFunctionActions
}
[System.Windows.RoutedEventHandler]$Script:CheckedMultiFileEventHandler = {

    if ($Global:MultiFileActionsReady) {
	    if ($WPFMultifileinsert.IsChecked) { # insert pages into multiple files

            $WPFmultifilegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "multifile1"
            } | foreach {
                $_.Isenabled = $true
            }
 
 <#         $WPFselectmultifile.isEnabled = $true
            $WPFRemovemultiFile.isEnabled = $true
            $WPFMultiInsertsourcefile.isEnabled = $true
            $WPFview_MultiInsertsourcefile.isEnabled = $true
            $WPFMultiFilePageSelection.isEnabled = $true
            $WPFShowPageHelp4.isEnabled = $true
            #$WPFExtractAsTyped.isEnabled = $true
            $WPFMultiInsertLocation_Start.isEnabled = $true
            $WPFMultiInsertLocation_End.isEnabled = $true
            $WPFMultiinsertlocation_before.isEnabled = $true
            $WPFmultiinsertlocation_after.isEnabled = $true
            $WPFmultiinsertasTyped.isEnabled = $true
#>
            $WPFMultiFileGo.isEnabled = $true
            $WPFmultifilegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "multifile2"
            } | foreach {
                $_.Isenabled = $false
            }

<#            $WPFMultiFilesPageNo.isEnabled = $false # this is handled through $WPFmultiinsertlocation_after

            $WPFMultiOverlayOption.isEnabled = $false
            $WPFMultiUnderlayOption.isEnabled = $false
            $WPFMultiOverlayDraft.isEnabled = $false
            $WPFMultiOverlayReview.isEnabled = $false
            $WPFMultiOverlayFinal.isEnabled = $false
            $WPFMultiOverlayArchived.isEnabled = $false
            $WPFMultiOverlayConfidential.isEnabled = $false
            $WPFMultiOverlayMostConfidential.isEnabled = $false
            $WPFMultiOverlayDontCopy.isEnabled = $false
            $WPFMultiOverlayDestroy.isEnabled = $false
            $WPFMultiOverlayPPTDraft.isEnabled = $false
            $WPFMultiOverlayPPTReview.isEnabled = $false
            $WPFMultiOverlayPPTFinal.isEnabled = $false
            $WPFMultiOverlayPPTDestroy.isEnabled = $false
#>
            $WPFMultiInsertsourcefilesize.text = "0"

	    } elseif ($WPFMultifilewatermark.IsChecked) {
		    #Multifile watermark is checked - watermark all files
		
            $WPFmultifilegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "multifile1"
            } | foreach {
                $_.Isenabled = $false
            }

<#          $WPFselectmultifile.isEnabled = $false
            $WPFRemovemultiFile.isEnabled = $false
            $WPFMultiInsertsourcefile.isEnabled = $false
            $WPFview_MultiInsertsourcefile.isEnabled = $false
            $WPFMultiFilePageSelection.isEnabled = $false
            $WPFShowPageHelp4.isEnabled = $false
            #$WPFExtractAsTyped.isEnabled = $false
            $WPFMultiInsertLocation_Start.isEnabled = $false
            $WPFMultiInsertLocation_End.isEnabled = $false
            $WPFMultiinsertlocation_before.isEnabled = $false
            $WPFmultiinsertlocation_after.isEnabled = $false
            $WPFmultiinsertasTyped.isEnabled = $false
            $WPFMultiFilesPageNo.isEnabled = $false
            $WPFMultiInsertsourcefilesize.text = "0"
#>

            $WPFMultiFileGo.isEnabled = $true
            $WPFmultifilegrid.Children | Where {
                $_.tag.length -gt 0 -AND $_.tag -match "multifile2"
            } | foreach {
                $_.Isenabled = $true
            }

<#          $WPFMultiOverlayOption.isEnabled = $true
            $WPFMultiUnderlayOption.isEnabled = $true
            $WPFMultiOverlayDraft.isEnabled = $true
            $WPFMultiOverlayReview.isEnabled = $true
            $WPFMultiOverlayFinal.isEnabled = $true
            $WPFMultiOverlayArchived.isEnabled = $true
            $WPFMultiOverlayConfidential.isEnabled = $true
            $WPFMultiOverlayMostConfidential.isEnabled = $true
            $WPFMultiOverlayDontCopy.isEnabled = $true
            $WPFMultiOverlayDestroy.isEnabled = $true
            $WPFMultiOverlayPPTDraft.isEnabled = $true
            $WPFMultiOverlayPPTReview.isEnabled = $true
            $WPFMultiOverlayPPTFinal.isEnabled = $true
            $WPFMultiOverlayPPTDestroy.isEnabled = $true
            $WPFMultiFileGo.isEnabled = $true
#>

	    }
    } else {

        # reset defaults on this tab

        $WPFselectmultifile.isEnabled = $false
        $WPFRemovemultiFile.isEnabled = $false
        $WPFMultiInsertsourcefile.isEnabled = $false
        $WPFview_MultiInsertsourcefile.isEnabled = $false
        $WPFMultiFilePageSelection.isEnabled = $false
        $WPFShowPageHelp4.isEnabled = $false
        #$WPFExtractAsTyped.isEnabled = $false

        $WPFMultiInsertAsTyped.Ischecked = $false
        $WPFMultiOverlayOption.isChecked = $false
        $WPFMultiUnderlayOption.isChecked = $false
        $WPFMultiOverlayDraft.isChecked = $false
        $WPFMultiOverlayReview.isChecked = $false
        $WPFMultiOverlayFinal.isChecked = $false
        $WPFMultiOverlayArchived.isChecked = $false
        $WPFMultiOverlayConfidential.isChecked = $false
        $WPFMultiOverlayMostConfidential.isChecked = $false
        $WPFMultiOverlayDontCopy.isChecked = $false
        $WPFMultiOverlayDestroy.isChecked = $false
        $WPFMultiOverlayPPTDraft.isChecked = $false
        $WPFMultiOverlayPPTReview.isChecked = $false
        $WPFMultiOverlayPPTFinal.isChecked = $false
        $WPFMultiOverlayPPTDestroy.isChecked = $false

        $WPFMultiInsertLocation_End.Ischecked = $true

        $WPFMultiInsertAsTyped.IsEnabled = $false
        $WPFMultiInsertLocation_Start.isEnabled = $false
        $WPFMultiInsertLocation_End.IsEnabled = $false
        $WPFMultiinsertlocation_before.isEnabled = $false
        $WPFmultiinsertlocation_after.isEnabled = $false
        $WPFMultiOverlayOption.IsEnabled = $false
        $WPFMultiUnderlayOption.IsEnabled = $false
        $WPFMultiOverlayDraft.IsEnabled = $false
        $WPFMultiOverlayReview.IsEnabled = $false
        $WPFMultiOverlayFinal.IsEnabled = $false
        $WPFMultiOverlayArchived.IsEnabled = $false
        $WPFMultiOverlayConfidential.IsEnabled = $false
        $WPFMultiOverlayMostConfidential.IsEnabled = $false
        $WPFMultiOverlayDontCopy.IsEnabled = $false
        $WPFMultiOverlayDestroy.IsEnabled = $false
        $WPFMultiOverlayPPTDraft.IsEnabled = $false
        $WPFMultiOverlayPPTReview.IsEnabled = $false
        $WPFMultiOverlayPPTFinal.IsEnabled = $false
        $WPFMultiOverlayPPTDestroy.IsEnabled = $false

        $WPFmultiinsertasTyped.isEnabled = $false
        $WPFMultiFilesPageNo.isEnabled = $false
        $WPFMultiFileGo.isEnabled = $false

        $WPFMultiInsertsourcefile.text = ""
        $WPFMultiFilePageSelection.text = ""
        $WPFMultiInsertsourcefilesize.text = "0"
    }
}
[System.Windows.RoutedEventHandler]$Script:Multifileoverwrite = {
    param ($sender,$e)
    if($WPFMultifileOverwrite.IsChecked) {
        $WPFmultifilefolderoutputselect.IsEnabled = $false
        $WPFremovemultifilefolderoutput.IsEnabled = $false
        $WPFmultifilefolderoutputpath.text = ""
        $WPFmultifilefolderoutputpath.IsEnabled = $false
        $WPFUseAsRoot.IsChecked = $false
        $WPFUseAsRoot.IsEnabled = $false
    } else {
        $WPFmultifilefolderoutputselect.IsEnabled = $true
        $WPFremovemultifilefolderoutput.IsEnabled = $true
        $WPFmultifilefolderoutputpath.text = ""
        $WPFmultifilefolderoutputpath.IsEnabled = $true
        $WPFUseAsRoot.IsChecked = $false
        $WPFUseAsRoot.IsEnabled = $true
    }
    CanIEnableMultiFunctionActions
}
[System.Windows.RoutedEventHandler]$Script:Multifilerename = {
    param ($sender,$e)
    if($WPFmultifilerename.IsChecked) {
        $WPFmultifilerenameprefix.IsEnabled = $true
        $WPFmultifilerenamesuffix.IsEnabled = $true
        $WPFmultifilerenametext.text = ""
        $WPFmultifilerenametext.IsEnabled = $true
    } else {
        $WPFmultifilerenameprefix.IsChecked = $false
        $WPFmultifilerenamesuffix.IsChecked = $false
        $WPFmultifilerenameprefix.IsEnabled = $false
        $WPFmultifilerenamesuffix.IsEnabled = $false
        $WPFmultifilerenametext.text = ""
        $WPFmultifilerenametext.IsEnabled = $false
    }
}
[System.Windows.RoutedEventHandler]$Script:MultifileSelectfile = {
    # we need to call this before file selection to ensure that we can catch the path error and show the right message from $Global:FilePathWarnings
	FileDetails -fileid 'MultiInsertsourcefile' -sizeboxnumber 9 -warningnumber 14 # $WPFMultiInsertsourcefile.Text 9 # Store file info. the 0 is the pages number box index
	$x = File $Global:Source_path
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFMultiInsertsourcefile.Text = $x
	    $Global:selected_MultiInsertsourcefile = $x
		FileDetails -fileid 'MultiInsertsourcefile' -filepath $WPFMultiInsertsourcefile.Text -update # Store file info. the 0 is the pages number box index
		$IsItOk = pagesinfo 'MultiInsertsourcefile' #store and Update main pages box number	
        if(!$IsItOk) {
            return
        }
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename # (Get-Item $WPFMultiInsertsourcefile.Text).Basename $Global:defaultdestination 
		if(($WPFMultiFilePageSelection.text).length -gt 0) { # we have entered some page selections already - check they dont exceed file length
     		if (Validate-ValueTooBig $WPFMultiFilePageSelection.Text 'MultiInsertsourcefile'){
				ShowMessagepopup $Global:WarningMessages.$Global:language.file1pagenoillegal 3
     		}		
		}
	} else {
        FileDetails -fileid 'MultiInsertsourcefile' -clean
    }
}
[System.Windows.RoutedEventHandler]$Script:Checkedmultiinsertlocation_after = {
    param ($sender,$e)
    if(($WPFmultiinsertlocation_after.IsChecked) -OR ($WPFmultiinsertlocation_before.IsChecked)) {
        $WPFMultiFilesPageNo.IsEnabled = $true
    } else {
        $WPFMultiFilesPageNo.text = ""
        $WPFMultiFilesPageNo.IsEnabled = $false
    }
}
[System.Windows.RoutedEventHandler]$Script:MultiFileActions = {
	# Check data has been provided necessary for multiple files actions
	# Check input folder path and if it exists
	#write-Host 'starting Multi-File module...'
    updateStatus "statustext_log" "Multifile: $($Global:WarningMessages.$Global:language.processstartup)"
	#write-host $Global:WarningMessages.$Global:language.processstartup
#Pseudo code
<#
    check source folder exists and check if subfolders are required - exit if error
    if rename new versions checked - then check if prefix or suffix text is present - exit if empty
    if overwrite is checked we dont check output folder - if not, we do - exit if error
    if we check output folder then if ok
        recreate source folder (plus optionally subfolders) under output folder, as root if specified
    get all PDF files from source structure
    store path, fullname (for checking pages), name, newname for renaming
    loop through allfiles and apply the requested change
    - insert pages 
    - apply watermark

#>
	if ($Global:Multifilefolderpath) {
		if (exists -Path $Global:Multifilefolderpath) {
		    #Write-host $Global:WarningMessages.$Global:language.multifilefolderok -f Yellow
            updateStatus "statustext_log" "Multifile: $($Global:WarningMessages.$Global:language.multifilefolderok)" -Append
            $WPFmultifilepathwarning.visibility = "hidden"
            $pathsplitpoint = ($Global:Multifilefolderpath -split '[\\]')[-1]
		} else {
			ShowMessagepopup $Global:WarningMessages.$Global:language.multifilefolderempty 3
            $WPFmultifilepathwarning.visibility = "visible"
		    #Write-host $Global:WarningMessages.$Global:language.multifilefolderempty -f Yellow				
			return
		}

	    if (!($WPFmultifileoverwrite.IsChecked)) {
            if($Global:Multifilefolderoutputpath) {
		        if (exists -Path $Global:Multifilefolderoutputpath) {
		            #Write-host $Global:WarningMessages.$Global:language.multifilefolderoutputok -f Yellow
                    updateStatus "statustext_log" "Multifile: $($Global:WarningMessages.$Global:language.multifilefolderoutputok)" -Append
                    $WPFmultifileoutputpathwarning.Visibility = "hidden"
		        } else {
			        ShowMessagepopup $Global:WarningMessages.$Global:language.multifilefolderoutputempty 3
                    $WPFmultifileoutputpathwarning.Visibility = "visible"
		            #Write-host $Global:WarningMessages.$Global:language.multifilefolderoutputempty -f Yellow				
			        return
		        }
	        } else {
			        ShowMessagepopup $Global:WarningMessages.$Global:language.multifilefolderoutputempty 3
                    $WPFmultifileoutputpathwarning.Visibility = "visible"
		            #Write-host $Global:WarningMessages.$Global:language.multifilefolderoutputempty -f Yellow				
			        return	
	        }
        } else {
            $Global:Multifilefolderoutputpath = $Global:Multifilefolderpath 
        }	
    } else {
			ShowMessagepopup $Global:WarningMessages.$Global:language.multifilefolderempty 3
		    #Write-host $Global:WarningMessages.$Global:language.multifilefolderempty -f Yellow				
			return	
	}

    # Now check the selected action parameters
    # INSERT PAGES
    if($WPFmultifileinsert.ischecked) { # inserting pages
        # Check a file has been select to get pages from
        # Check page selection
	    #write-Host 'Starting multi-file insert module...'
	    #write-host $Global:WarningMessages.$Global:language.processstartup
        updateStatus "statustext_log" "Multifile Insert: $($Global:WarningMessages.$Global:language.processstartup)" -Append
	    if ($Global:selected_MultiInsertsourcefile) {
		    if (exists -Path $Global:selected_MultiInsertsourcefile) { 
		        #Write-host $Global:WarningMessages.$Global:language.multifileinsertfileok -f Yellow
                updateStatus "statustext_log" "Multifile Insert: $($Global:WarningMessages.$Global:language.multifileinsertfileok)" -Append
		    } else {
				ShowMessagepopup $Global:WarningMessages.$Global:language.multifileinsertfileempty 3
			    return
		    }
	    } else {
				ShowMessagepopup $Global:WarningMessages.$Global:language.multifileinsertfileempty 3			
			    return	
	    }

        if ((($WPFmultiinsertlocation_after.IsChecked) -OR ($WPFmultiinsertlocation_before.IsChecked)) -AND ($WPFMultiFilesPageNo.text).length -eq 0){ # selected "after this page" but no page number added
	        ShowMessagepopup $Global:WarningMessages.$Global:language.multifileafterpagenoempty 3
	        return
        }

	    # Get page ranges and convert to >> inclusive << page ranges (i.e. we invert the selection)
        # if we want to use the page ranges as typed - dont work out the page ranges but do check for errors

	    if (($WPFMultiFilePageSelection.text).length -gt 0) { # if empty we use the whole file
		    #Write-host $Global:WarningMessages.$Global:language.pageselectionpresent -f Yellow
            updateStatus "statustext_log" "Multifile Insert: $($Global:WarningMessages.$Global:language.pageselectionpresent)" -Append
			# final check no illegal params
            try {
                CheckIllegalPageOptions $WPFMultiFilePageSelection.text
            } catch {
		    	#Write-host $Global:WarningMessages.$Global:language.illegalpageparams -f Yellow		
                updateStatus "statustext_log" "Multifile Insert: $($Global:WarningMessages.$Global:language.illegalpageparams)" -Append
				ShowMessagepopup $Global:WarningMessages.$Global:language.illegalpageparams 3
				return
            }
			if (Validate-ValueTooBig $WPFMultiFilePageSelection.Text 'MultiInsertsourcefile'){
				ShowMessagepopup $Global:WarningMessages.$Global:language.pageselectiontolarge 3
				return				
     		}	

			$Global:rangeStrings = [PSCustomObject]@{}
	        if(!($WPFMultiInsertAsTyped.Ischecked)) {
			    #
			    # [1] Gather and convert the ranges into a consolidated set of numbers and ranges
			    #
			    # convertrangetohash $ranges
			    $filelength = [int]$Global:FileDetails['MultiInsertsourcefile'].filesize 
			    $ranges = $WPFMultiFilePageSelection.text  #'4, 2, 5, 14-12,16-18,20-10,r3-r1,285-290,r1-r4,388-z,z'#,r55,420-440:even,450-470:odd'

			    $names = @("Copy","Remove") # Remove is never used in multifile operations. "Remove" is the corollary to the "Copy" range from the file you are getting pages from.
			    FinaliseRangeSelectionStrings $ranges $filelength $names 
            } else {
            	$Global:rangeStrings.Copy = $WPFMultiFilePageSelection.text
            }

    	} else {
	    	# Selected to take the whole of the file
	        #Write-host $Global:WarningMessages.$Global:language.pageselectionAll -f Yellow
            updateStatus "statustext_log" "Multifile Insert: $($Global:WarningMessages.$Global:language.pageselectionAll)" -Append
			$Global:rangeStrings = [PSCustomObject]@{}
            $Global:rangeStrings | Add-Member -MemberType NoteProperty -Name 'Copy' -Value ''
	    }

    }
  
    # WATERMARK FILES
    $Layoptionchosen = "" # include here so logging doesnt error out when looking for this variable if only inserting.
    $watermarkfile = "" # include here so logging doesnt error out when looking for this variable if only inserting.
    if($WPFmultifilewatermark.ischecked) { # we are watermarking pages
	
       updateStatus "statustext_log" "Multifile Watermark: $($Global:WarningMessages.$Global:language.processstartup)" -Append

	    # Check data has been provided necessary to extract pages
	    # Check file path and if it exists

	    $watermarks = [ordered]@{}
	    $watermarks.add('multioverlayDRAFT',$Global:ScriptPath + '\templates\DRAFT.pdf')
	    $watermarks.add('multioverlayREVIEW',$Global:ScriptPath + '\templates\FOR-REVIEW.pdf')	
	    $watermarks.add('multioverlayFINAL',$Global:ScriptPath + '\templates\FINAL.pdf')	
	    $watermarks.add('multioverlayARCHIVED',$Global:ScriptPath + '\templates\ARCHIVED.pdf')	
	    $watermarks.add('multioverlayCONFIDENTIAL',$Global:ScriptPath + '\templates\CONFIDENTIAL.pdf')	
	    $watermarks.add('multioverlayMOSTCONFIDENTIAL',$Global:ScriptPath + '\templates\MOST-CONFIDENTIAL.pdf')		
	    $watermarks.add('multioverlayDONTCOPY',$Global:ScriptPath + '\templates\DONT-COPY.pdf')						
	    $watermarks.add('multioverlayDESTROY',$Global:ScriptPath + '\templates\DESTROY.pdf')	
	    $watermarks.add('MultiOverlayPPTDraft',$Global:ScriptPath + '\templates\PPT-DRAFT.pdf')		
	    $watermarks.add('MultiOverlayPPTReview',$Global:ScriptPath + '\templates\PPT-REVIEW.pdf')		
	    $watermarks.add('MultiOverlayPPTFinal',$Global:ScriptPath + '\templates\PPT-FINAL.pdf')				
	    $watermarks.add('MultiOverlayPPTDestroy',$Global:ScriptPath + '\templates\PPT-DESTROY.pdf')
	
	    $options = [ordered]@{}						
	    $options.add('MultiOverlayOption','--overlay')
	    $options.add('MultiUnderlayOption','--underlay')	

        $ClickedOption = ($WPFmultifilegrid.Children | Where {
            $_ -is [System.Windows.Controls.RadioButton] -AND $_.groupname -eq "groupbox14" -AND $_.IsChecked }).name
        $ClickedBackground = ($WPFmultifilegrid.Children | Where {
            $_ -is [System.Windows.Controls.RadioButton] -AND $_.groupname -eq "groupbox15" -AND $_.IsChecked }).name


	    if(($ClickedOption -eq $null) -or ($ClickedBackground -eq $null)) {
		    ShowMessagepopup $Global:WarningMessages.$Global:language.watermarkoptionmissing 3
            return
	    }	
	
        $Layoptionchosen = $options[$ClickedOption]
        $watermarkfile = $watermarks[$ClickedBackground]

# Different method
#	    $layoptions = ($WPFOverlayOption.Ischecked, $WPFUnderlayoption.Ischecked)
#	    $background = ($WPFOverlayRadioDraft.IsChecked, $WPFOverlayRadioReview.IsChecked, $WPFOverlayRadioFinal.IsChecked, $WPFOverlayRadioArchived.IsChecked,$WPFOverlayRadioConfidential.IsChecked,$WPFOverlayRadioMostconfidential.IsChecked,$WPFOverlayRadioDontCopy.IsChecked,$WPFOverlayRadioDestroy.IsChecked,$WPFOverlayPPTDraft.IsChecked,$WPFOverlayPPTReview.IsChecked,$WPFOverlayPPTFinal.IsChecked,$WPFOverlayPPTDestroy.IsChecked)
#	    $Layoptionchosen = $options[@($options.keys)[$layoptions.IndexOf($true)]]
#	    $watermarkfile = $watermarks[@($watermarks.keys)[$background.IndexOf($true)]]
    
    }

	# Get all files and prepare the action list.
    $i = 1
    $allfiles = [ordered]@{}

    if($WPFmultifilerename.ischecked) { # we are renaming the original files.
       # Check if prefix or suffix text exists
        if(($WPFmultifilerenametext.text).length -gt 0) { # we are renaming the original files.
            #Write-host $Global:WarningMessages.$Global:language.multifilerenameselected -f Yellow				
            updateStatus "statustext_log" "Multifile: $($Global:WarningMessages.$Global:language.multifilerenameselected)" -Append
        } else {
            ShowMessagepopup $Global:WarningMessages.$Global:language.multifilerenametextempty 3
            #Write-host $Global:WarningMessages.$Global:language.multifilerenametextempty  -f Yellow				
            return	
        }
        #check we have selected either prefix or suffix
        if(!($WPFmultifilerenameprefix.ischecked) -AND !($WPFmultifilerenamesuffix.ischecked)) {
            ShowMessagepopup $Global:WarningMessages.$Global:language.multifilerenameixempty 3
            return
        } 
    }

    $smallestpagenum = 10000 # start with an extreme page number!
    $getthefiles = @{} # Store selected PDF file details

    # check if we want subfolders searched
    if($WPFincludesubfolders.ischecked) { 
        $getthefiles = get-childitem -Path $Global:Multifilefolderpath -Recurse -Filter *.pdf
    } else {
        $getthefiles = get-childitem -Path $Global:Multifilefolderpath -Filter *.pdf
    }   
    $rootfolder = ($Global:Multifilefolderpath -split '[\\]')[-1]  
    
    # COM object to get Last modified date of original file so we can set the new one the same.
    $fffshell = New-Object -COMObject Shell.Application       
    $targetfilelist = @{} #store filepaths and last modified date

    $getthefiles | Foreach-Object {
        $thefiles = @{}
        if($WPFmultifilerename.ischecked) {
            if($WPFmultifilerenameprefix.ischecked) { 
                $ixtext = $WPFmultifilerenametext.text + '_'
                $newname = $ixtext + $_.basename + $_.extension
            } else {
                $ixtext = '_' + $WPFmultifilerenametext.text
                $newname = $_.basename + $ixtext + $_.extension
            }
        } else {
            $newname = $_.name
        }
        $thefiles.add("FullName",$_.fullname)
        $thefiles.add("Name",$_.name)
        $thefiles.add("Directory",$_.directory)
        $thefiles.add("NewName",$NewName)

        $folder = Split-Path $_.fullname
        $file = Split-Path $_.fullname -Leaf
        $shellfolder = $fffshell.Namespace($folder)
        $shellfile = $shellfolder.ParseName($file)

        # actual date retrieved will be offset positively by timeone difference from UTC (e.g. CEST (summertime) is 1 hour)
        # so actual time is 12:04 but date reported will be 13:04.  We need to remove the offset (we do this in minutes)
        $thefiles.add("LastModified",($shellfile.ModifyDate).AddMinutes((($(get-timezone).BaseUtcOffset.TotalMinutes) * -1)))

        # Get the actual target path and file name
        $filelocation = (get-item $_.fullname).Directory.FullName  #[System.IO.Path]::GetDirectoryName($_.fullname)
        if($WPFuseasroot.ischecked) {
            $targetname = $filelocation.Replace($Global:Multifilefolderpath,$Global:Multifilefolderoutputpath)
        } else {
            $targetname = $filelocation.Replace($Global:Multifilefolderpath,$Global:Multifilefolderoutputpath.trimend("\") + "\"+$rootfolder)
        }
        $targetfullname = $targetname.trimend("\") + "\" + $newname
        $thefiles.add("TargetFullName", $targetFullname)

        $filedateinfo = ($targetfullname,$thefiles.LastModified)
        $targetfilelist.add($i,$filedateinfo)

        # Get the number of pages in the file
        $pagesize = multifilepagesinfo $_.fullname
        $thefiles.add("Pages",$pagesize)

        # establish how many pages there are in each file - getting minimum
        $smallestpagenum = [math]::min($pagesize, $smallestpagenum)

        #Add the to file collection table
        $Allfiles.add($i,$thefiles)
        $i++
    }
    
    # Release the COM object used to get the last modified date
    [System.Runtime.InteropServices.Marshal]::ReleaseComObject([System.__ComObject]$fffShell) | Out-Null

    # so we have all the files.
    # all the options appear to be correct

    #Recreate the target folder structure if overwrite has not been selected
    if(!($WPFmultifileoverwrite.IsChecked)) { 
        #check if target folder is to be used as root
        #eg, I am to copy folder \apps\... with all pdf's
        # if target is \fff and use as source root, then the files & folders in \apps will go into \fff
        # if not used as root, then files and folders in \apps would go into \fff\apps

        if($WPFuseasroot.IsChecked) {
            if($WPFincludesubfolders.ischecked) { 
#                Get-ChildItem $Global:Multifilefolderpath -Recurse -directory | Copy-Item -Destination {$_.FullName.Replace($Global:Multifilefolderpath, $Global:Multifilefolderoutputpath )}  -Force
                $files = Get-ChildItem -Path $Global:Multifilefolderpath -Recurse | ? { $_.Name -like "*.pdf" }
            } else {
#                Get-ChildItem $Global:Multifilefolderpath -directory | Copy-Item -Destination {$_.FullName.Replace($Global:Multifilefolderpath, $Global:Multifilefolderoutputpath )}  -Force
                $files = Get-ChildItem -Path $Global:Multifilefolderpath | ? { $_.Name -like "*.pdf" }
            }
            $files | % {
                $targetname = $_.directory.fullname.Replace($Global:Multifilefolderpath, $Global:Multifilefolderoutputpath)
                New-Item -Path $targetname -ItemType Directory -Force -ErrorAction SilentlyContinue
            }
        } else {
            if($WPFincludesubfolders.ischecked) { 
#                Copy-Item -Path $Global:Multifilefolderpath -Destination $Global:Multifilefolderoutputpath -Filter {PSIsContainer} -Recurse -Force
                $files = Get-ChildItem -Path $Global:Multifilefolderpath -Recurse | ? { $_.Name -like "*.pdf" }
            } else {
#                Copy-Item -Path $Global:Multifilefolderpath -Destination $Global:Multifilefolderoutputpath -Filter {PSIsContainer} -Force
                $files = Get-ChildItem -Path $Global:Multifilefolderpath | ? { $_.Name -like "*.pdf" }
            }
            $files | % {
                $targetname = $_.directory.fullname.Replace($Global:Multifilefolderpath, $Global:Multifilefolderoutputpath.trimend("\") + "\"+$rootfolder)
                New-Item -Path $targetname -ItemType Directory -Force -ErrorAction SilentlyContinue
            }
        }
    }

    # Now expedite the action by creating all the necessary execution jobs

    $joblist = [ordered]@{} # store the actions to execute
    $insertlocation = ""

	#write-Host 'Adding jobs to queue...'
    updateStatus "statustext_log" "Multifile: Adding jobs to queue..." -Append
    if(($WPFMultiFilesPageNo.text).length -gt 0) {
        try {
            $minpagesize = [int]$WPFMultiFilesPageNo.text
        }
        catch {
            $minpagesize = 0
        }
    }

    $n1 = ($Global:rangeStrings.Copy) -join "," 

    if($WPFmultifileinsert.ischecked) { 
        # we are inserting pages
        $numberstext = 'multifileinsert'
        $insertlocation = (($WPFmultifilegrid.Children | Where {
                $_ -is [System.Windows.Controls.RadioButton] -AND $_.groupname -eq "groupbox13" -AND $_.IsChecked }).name).Substring(20)
        $AllFiles.GetEnumerator() | foreach-object {
            $fname = ($(($_.value)).fullname).trim()
            $tname = ($(($_.value)).targetfullname).trim()
            $amountofpages = $(($_.value)).pages
            $jobkey = $_.key
            # If the pages selected are to be inserted before or after a specific page number
            # we check the target file to see if it has that number of pages and if not we skip it.
            # the unmber of pages is here: amountofpages
            # the target page to prepend or append the pages to is: $WPFMultiFilesPageNo
            switch ([int]$minpagesize) { # we selected before or after a specific page, but they equate to before the start (pp1) of after the end of the target file (z)
                1 { $insertlocation = 'Start'}
                $amountofpages {$insertlocation = 'End' }
            }
            switch ($insertlocation) {
                'Start' {
            	    $jobstring = '"' + $fname + '" --pages ' + '"' + ($Global:selected_MultiInsertsourcefile).trim() + '" ' + $n1 + ' . -- "' + $tname + '"'
				    $joblist.Add($jobkey,$jobstring)						
                }
                'End' {
		            $jobstring = '"' + $fname + '" --pages ' + '. "' + ($Global:selected_MultiInsertsourcefile).trim() + '" ' + $n1 + ' -- "' + $tname + '"'				
				    $joblist.Add($jobkey,$jobstring)	
                }
                'before' {
                    if([int]$amountofpages -ge [int]$minpagesize) { #check file is large enough to support the request
		                $filebreak =  [math]::Max(1,[int]$minpagesize - 1)  
		                $filebreak2 = [int]$minpagesize
		                $part1 = "1-$filebreak"
		                $part2 = "$filebreak2-"+ 'z' #[int]$amountofpages            
		                $jobstring = '"' + $fname + '" --pages . ' + $part1 + ' "' + ($Global:selected_MultiInsertsourcefile).trim() + '" . ' + $part2 + ' -- "' + $tname + '"'
				        $joblist.Add($jobkey,$jobstring)	
                    }
                }
                'after' {
                    if([int]$amountofpages -ge [int]$minpagesize) { 
			            $filebreak = [int]$minpagesize
			            $filebreak2 = [int]$minpagesize + 1
		                $part1 = "1-$filebreak"
		                $part2 = "$filebreak2-"+ 'z' # [int]$amountofpages
		                $jobstring = '"' + $fname + '" --pages . ' + $part1 + ' "' + ($Global:selected_MultiInsertsourcefile).trim() + '" . ' + $part2 + ' -- "' + $tname + '"'
				        $joblist.Add($jobkey,$jobstring)	
                    }
                }
            }

        }
    } else {
        # we are adding watermarks
        $numberstext = 'multifilewatermark'
        $AllFiles.GetEnumerator() | foreach-object {

            $fname = $(($_.value)).fullname
            $tname = $(($_.value)).targetfullname
            $jobkey = $_.key

	        $jobstring = '"' + $fname + '" '+ $Layoptionchosen + ' "' + $watermarkfile + '" --from= --repeat=1 -- "' + $tname + '"'
		    $joblist.Add($jobkey,$jobstring)
        }

    }

	#Update job numbers
	$job = ([int]$Global:JobNumbers.$numberstext + 1).ToString().PadLeft(5,'0')
    $i=0

    #Capture log
    StartJobLogging "Multi File actions" $Job
    UpdateLogVars $Global:MultifilesLog
    vardump $Global:MultifilesLog
    $global:LastJobOutputfilepath = $Global:Multifilefolderoutputpath

	$joblist.GetEnumerator() | ForEach-Object {	
    	$Global:Params = $($_.Value)
		$i++

        #Capture execution params in logfile
        AppendJobEntryToLog $i

		if($i -lt $joblist.count) {
			ExecutePDFUtility $false $numberstext $Job # multiple jobs - surpress popup until the last one
		} else {
			ExecutePDFUtility $true	$numberstext $Job # last job - show popup of completion.
		}
	}
    if($numberstext -eq 'multifilewatermark' -and $Global:KeepLastModifiedDate) {
        # all we have done is watermark the files, so retain the original last modified date
        AppendJobEntryToLog "Resetting Last modified dates on files"
        GetSetLastModifiedDate -filedetails $targetfilelist
    }
    StopJobLogging
}

#----------------------  Multi-file Functions

#----------------------  Attachment Functions

[System.Windows.RoutedEventHandler]$Script:attachment_selectfile = {
    # we need to call this before file selection to ensure that we can catch the path error and show the right message from $Global:FilePathWarnings
	FileDetails -fileid 'attachmentfile' -sizeboxnumber 10 -warningnumber 17  # $WPFselectattachmentfile.Text 10 # Store file info. the 0 is the pages number box index
	$x = File $Global:Source_path
	start-Sleep -m 20
	if(assertpath $x) {
		$WPFattachmentfile.text = $x
	    $Global:selected_attachmentfile = $x
		FileDetails -fileid 'attachmentfile' -filepath $WPFattachmentfile.Text -update # Store file info. the 0 is the pages number box index
		$IsItOk = pagesinfo 'attachmentfile' #store and Update main pages box number
        if(!$IsItOk) {
            return
        }
		$IsItOk = pagesinfo 'attachmentfile' $true #get current attachments number
        if(!$IsItOk) {
            return
        }	
        # If atachments is 0 then disable the remove option.
        if($WPFcurrentattachments.Text.Trim() -eq "0") {
            $WPFRemoveAttachments.IsEnabled = $false
            $WPFAttachmentlistview.IsEnabled = $false
            $WPFExtractAttachments.IsEnabled = $false
        } else {
            $WPFRemoveAttachments.IsEnabled = $true
            $WPFAttachmentlistview.IsEnabled = $true
            $WPFExtractAttachments.IsEnabled = $true
            #Populate listview tih attacehments
        }
        New-Item -Path $PSScriptRoot -Name "filenametmp.txt" -ItemType "file" -Value $x -Force | out-null
		$basename = (Get-Item -literalpath (gc "$PSScriptRoot\filenametmp.txt")).basename 
	} else {
        FileDetails -fileid 'attachmentfile' -clean
    }
}
[System.Windows.RoutedEventHandler]$Script:selectedAttachment = {
    #write-host $WPFAttachmentListView.SelectedItem.AttachmentName
    # While this is called - actually now with multi-select turned on it doesnt actually play a part
    # when we hit "Extract" button - we get the selected items at that point.
    $Global:attachmenttoextract = $WPFAttachmentListView.SelectedItem.AttachmentName
}
[System.Windows.RoutedEventHandler]$Script:ExtractTheAttachment = {
    #write-host $WPFAttachmentListView.SelectedItem.AttachmentName

    $WPFextractrunningnotification.text = "Running..."
    sleep 2

    $numselectedattachments = $WPFAttachmentListView.SelectedItems.Count
    if($numselectedattachments -gt 0) {
       $selectedattachmentkeys = [System.Collections.Generic.List[string]]::new()
       $WPFAttachmentListView.SelectedItems | ForEach-Object {
           $selectedattachmentkeys.add($_.attachmentname)
       }
    }
    #$Global:attachmenttoextract = $WPFAttachmentListView.SelectedItem.AttachmentName
    Set-Location -ErrorAction Stop -LiteralPath $PSScriptRoot
    # WORKING BELOW
    # execute the small cmd file which will extract an attachment found in a PDF
    # needs to be executed under cmd.exe (ONY WINDOWS) because of encoding issues with the outputs
    # This currently has been proven to work with NL based machines (code page 437)
    # depending on the country specific base OS encoding this may not work.

	#Check destination is available otherwise use default of 'my documents'
	if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		$outputpath = $Global:DestinationDefault.trim()
	} else {
		$outputpath = $Global:Output_path.trim()
	}

    $cmdline = '"%~1" "%~2" --show-attachment="%~3" > "%~4"'
    New-Item -Path $PSScriptRoot -Name "getit.cmd" -ItemType "file" -Value $cmdline -Force | out-null
    sleep 1

    $filepath = $Global:selected_attachmentfile
    $qpdfstring = $Global:qpdf_path + "\qpdf.exe"
    $global:LastJobOutputfilepath = $outputpath
    $executestring = "cmd.exe"

    $selectedattachmentkeys | ForEach-Object {
        $keystring = "$_"
        $outstring = $outputpath + "\" + $keystring
        $params = " /c getit.cmd ""$qpdfstring"" ""$filepath"" ""$keystring"" ""$outstring"""
        & $executestring $params
        sleep 1
    }
    $WPFAttachmentListView.UnselectAll()
    $WPFextractrunningnotification.text = "Not Running."
    $WPFpopupJobDonefolder.IsOpen = $true

}
[System.Windows.RoutedEventHandler]$Script:Selectattachmentfolder = {
    param ($sender,$e)
    $selectwhichfolder = $sender.name
	FileDetails -fileid "attachmentfolderpath" -sizeboxnumber 12 -warningnumber 17 # Store folder info.
	$x = Folder $Global:Source_path
	if(assertpath $x) {
        $WPFattachmentfolderpath.Text = $x
        Set-Variable -Name "attachmentfolderpath" -Value $x -Scope Global
	    FileDetails -fileid "attachmentfolderpath" -filepath $WPFattachmentfolderpath.Text -update
	} else {
        FileDetails -fileid 'attachmentfolderpath' -clean
    }
    $getthefiles = @{} # Store selected PDF file details
    $getthefiles = get-childitem -Path $Global:attachmentfolderpath -Filter *.pdf
    $Global:FileSizeTextboxes[$Global:FileDetails["attachmentfolderpath"].boxnumber].text = $getthefiles.count
}
[System.Windows.RoutedEventHandler]$Script:Onlyremoveattachments = {
    param ($sender,$e)
    if($WPFremoveattachments.IsChecked) {
        $WPFattachmentgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -eq "attachmenttag1"
        } | foreach {
            $_.Isenabled = $false
        }
    } else {
        $WPFattachmentgrid.Children | Where {
            $_.tag.length -gt 0 -AND $_.tag -eq "attachmenttag1"
        } | foreach {
            $_.Isenabled = $true
        }
    }
}
[System.Windows.RoutedEventHandler]$Script:AttachmentActions = {
	# Check data has been provided necessary for multiple files actions
	# Check input folder path and if it exists
	#write-Host 'starting Multi-File module...'
    updateStatus "statustext_log" "Attachments: $($Global:WarningMessages.$Global:language.processstartup)"
	#write-host $Global:WarningMessages.$Global:language.processstartup
#Pseudo code
<#
    check source folder exists - exit if error
    check output folder
    get all PDF files from source folder
    loop through allfiles and add them to command string to run to add the attachments
    output renamed file to output folder.

#>
	if ($Global:selected_attachmentfile) {
		if (exists -Path $Global:selected_attachmentfile) {
		    #Write-host $Global:WarningMessages.$Global:language.attachmentfolderok -f Yellow
            updateStatus "statustext_log" "Attachments: $($Global:WarningMessages.$Global:language.attachmentfileok)" -Append
            $WPFnewattachmentspathwarning.visibility = "hidden"
		} else {
			ShowMessagepopup $Global:WarningMessages.$Global:language.attachmentfileempty 3
            $WPFnewattachmentspathwarning.visibility = "visible"
		    #Write-host $Global:WarningMessages.$Global:language.attachmentfolderempty -f Yellow				
			return
		}
    }

    #Check destination is available otherwise use default of 'my documents'
	if(!(($Global:Output_path.Length -gt 0) -and (exists -path $Global:Output_path))) {
		$outputpath = $Global:DestinationDefault.trim()
	} else {
		$outputpath = $Global:Output_path.trim()
	}

    $joblist = [ordered]@{} # store the actions to execute
    $jobstring = $null

    #core output filename
    $WPFAttachmentFileName = $Global:FileDetails['attachmentfile'].basename

    If($WPFremoveattachments.IsChecked) {

	    #Update job numbers
	    $job = ([int]$Global:JobNumbers.attachments + 1).ToString().PadLeft(5,'0')
        
        $attachmentkeys | foreach-object {
            $content = """$($_)"""
            $jobstring += "--remove-attachment=$content "
        }
        $jobstring += '"' + $Global:selected_attachmentfile + '" '
        $jobstring += '-- "' + $outputpath.trim() + "\" + $WPFAttachmentFileName.trim() + '-' + $job.trim() + '-with-attachments.pdf"'

        $joblist.Add('Attach',$jobstring)

    } else {
	    if ($Global:attachmentfolderpath) {
		    if (exists -Path $Global:attachmentfolderpath) {
		        #Write-host $Global:WarningMessages.$Global:language.attachmentfolderok -f Yellow
                updateStatus "statustext_log" "Attachments: $($Global:WarningMessages.$Global:language.attachmentfolderok)" -Append
                $WPFnewattachmentspathwarning.visibility = "hidden"
		    } else {
			    ShowMessagepopup $Global:WarningMessages.$Global:language.attachmentfolderempty 3
                $WPFnewattachmentspathwarning.visibility = "visible"
		        #Write-host $Global:WarningMessages.$Global:language.attachmentfolderempty -f Yellow				
			    return
		    }

        } else {
			    ShowMessagepopup $Global:WarningMessages.$Global:language.attachmentfolderempty 3
		        #Write-host $Global:WarningMessages.$Global:language.attachmentfolderempty -f Yellow				
			    return	
	    }

	    #Update job numbers
	    $job = ([int]$Global:JobNumbers.attachments + 1).ToString().PadLeft(5,'0')

 	    # Get all files and prepare the attachment action cmd line.
        $getthefiles = @{} # Store selected PDF file details
        $getthefiles = get-childitem -Path $Global:attachmentfolderpath -Filter *.pdf

        $getthefiles | Foreach-Object {
            $content = """$($_.FullName)"""
            $jobstring += "--add-attachment $content -- "
        }

        $jobstring += '"' + $Global:selected_attachmentfile + '" '
        $jobstring += '"' + $outputpath.trim() + "\" + $WPFAttachmentFileName.trim() + '-' + $job.trim() + '-with-attachments.pdf"'

        $joblist.Add('Attach',$jobstring)	

    }	

    # all the options appear to be correct
    # Now expedite the action by creating all the necessary execution jobs
    # so we have all the files.
	$Global:Params = $joblist.Attach	

	#write-Host 'Adding jobs to queue...'
    updateStatus "statustext_log" "Attachments: Adding jobs to queue..." -Append

    #Capture log
    StartJobLogging "Attachment actions" $Job
    UpdateLogVars $Global:AttachmentsLog
    vardump $Global:AttachmentsLog
    $global:LastJobOutputfilepath = $outputpath
    $numberstext = "attachments"

	$joblist.GetEnumerator() | ForEach-Object {	
    	$Global:Params = $($_.Value)
		$i++

        #Capture execution params in logfile
        AppendJobEntryToLog $i

		if($i -lt $joblist.count) {
			ExecutePDFUtility $false $numberstext $Job # multiple jobs - surpress popup until the last one
		} else {
			ExecutePDFUtility $true	$numberstext $Job # last job - show popup of completion.
		}
	}
    StopJobLogging
}

#----------------------  Attachment Functions
<# Drag Event to validate file extensions for drop effect
[System.Windows.RoutedEventHandler]$Script:DraggyOne = {
    param ($sender,$e)
    if ($_.Data.GetDataPresent([Windows.Forms.DataFormats]::FileDrop)) {
        foreach ($filename in $_.Data.GetData([Windows.Forms.DataFormats]::FileDrop)) {
            if(([System.IO.Path]::GetExtension($filename).ToUpper() -eq ".TXT")) {
                $_.Effects = [System.Windows.DragDropEffects]::All
                Write-Host 'Dropfile is a .TXT'
            }
            else {
                $_.Effects = [System.Windows.DragDropEffects]::None
                Write-Host 'Dropfile is NOT a .TXT'
            }
        }
    }
}
#>
#----------------------  Execute Function

Function ExecutePDFUtility ($showpopup, $task, $Job) {

# Exit codes
#0 no errors or warnings were found
#1 not used
#2 errors were found; the file was not processed
#3 warnings were found without errors

#    $Global:CurrentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
#    $Global:CurrentUser = $Global:CurrentUser.Substring(3,[System.Security.Principal.WindowsIdentity]::GetCurrent().Name.ToString().Length - 3)    

# check qpdf Path first
	if($Global:Qpdf_Path.length -eq 0) {
        updateStatus "statustext_log" "Action Execution: Oops! Cant find the qpdf path!!  On the settings tab, please select the folder with QPDF files (../bin)." -Append
		ShowMessagePopup $Global:WarningMessages.$Global:language.Noqpdfpathset 3	
		#$wshell = New-Object -ComObject Wscript.Shell
		#$wshell.Popup("On the settings tab, please select the folder with QPDF files (../bin).",0,"Note!",0x1 + 4096)	
        return
    }


    $proc = Start-Process -WindowStyle hidden -FilePath "qpdf.exe" -WorkingDirectory $Global:Qpdf_Path -ArgumentList $Global:Params -PassThru

    #Wait-Process -InputObject $proc # CRASHES IT!!!!
    $handle = $proc.Handle # cache proc.Handle
    $proc.WaitForExit();

    #$startExe = new-object System.Diagnostics.ProcessStartInfo -args PowerShell.exe
    #$startExe.verbs
    if ($proc.ExitCode -ne 0) {
        #Write-Warning "Oops! Something went wrong. Please pass this code the log file job-transcript-$FileLogdate.txt back to the author <robert.tucker@ing.com> $($proc.ExitCode)"
        #Write-Warning "Please review the log file job-transcript-$FileLogdate.txt : $($Global:Params)"		
        updateStatus "statustext_log" "Action Execution: Oops! Something went wrong. Please pass this code ($($proc.ExitCode)) and the log 'job-transcript-$FileLogdate.txt' to the support page" -Append
    	#$wshell = New-Object -ComObject Wscript.Shell
    	#$wshell.Popup("Operation Failed! See console output.",0,"Done",0x1 + 4096)
		# The job could have failed completely or it could be a warning.
		# check if the output file was created before taioring the message
		# get last string component whic is the output file name.
		$Global:Params -match " -- (?<content>.*)"
		$filename = ($matches['content']).replace('"','')
		if(exists -path $filename) { # output file was created so its probably warning
			ShowMessagepopup $Global:WarningMessages.$Global:language.jobwarning 3
            AppendJobEntryErrorToLog $Job $proc.ExitCode $true # $false means its a warning
            #Add-content -path $global:logfile $Global:WarningMessages.$Global:language.jobwarning ([Environment]::NewLine)
			# since a warning we update statssx if this is the final task execution i.e. $showpopup is True
			if($showpopup) {
				UpdateSettings $task $Job
				UpdateJobNumbers $false $task $Job				
			}
		} else {
            AppendJobEntryErrorToLog $Job $proc.ExitCode $false # $false means its an error
            #Add-content -path $global:logfile $Global:WarningMessages.$Global:language.jobfailed ([Environment]::NewLine)
			ShowMessagepopup $Global:WarningMessages.$Global:language.jobfailed 1
		}
    } else {
		if($showpopup) {
    		#$wshell = New-Object -ComObject Wscript.Shell
    		#$wshell.Popup("Operation Completed",0,"Done",0x1 + 4096)
            #Add-content -path $global:logfile $Global:WarningMessages.$Global:language.jobcompleted ([Environment]::NewLine)
			#ShowMessagepopup $Global:WarningMessages.$Global:language.jobcompleted 5
			UpdateSettings $task $Job
			UpdateJobNumbers $false $task $Job			
            $WPFpopupJobDonefolder.IsOpen = $true
		}
	}
    #CleanGlobals
    #CleanFields
    #PDFRefreshForm
}

#----------------------  Post Form Load Actions

Function formloaded () {
		AddSizeTextBoxes
        AddFilePathWarnings
        HideWarnings
		SetDefaults
        SetLoggingSets
        if($Global:IsFirstTime) {
            $WPFpopupSettings.IsOpen = $true
        }
}

# --------------------- Assign actions to form components.
     
#Tab: Settings
$WPFqpdfselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $settings_qpdfButtonHandler)
$WPFsourceselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $settings_sourceButtonHandler)
$WPFoutputselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $settings_outputButtonHandler)
$WPFqpdf_path.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFsource_path.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFoutput_path.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFOGVFileSelection.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $FileSelectionDialogEventHandler)
$WPFHideChoices.AddHandler([System.Windows.Controls.Button]::ClickEvent, $SimplifyHandler)
$WPFRetainLastModifiedDate.AddHandler([System.Windows.Controls.Button]::ClickEvent, $KeepModifiedDateHandler)

#Tab: Insert & Extract
$WPFInsertselectfile1.AddHandler([System.Windows.Controls.Button]::ClickEvent, $insert_selectfile1)
$WPFInsert_sourcefile1.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFView_Insert_sourcefile1.AddHandler([System.Windows.Controls.Button]::ClickEvent, $viewfile)
$WPFRemoveInsertFile1.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFShowPageHelp.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Pages_Help)
$WPFInsertGoFile1.AddHandler([System.Windows.Controls.Button]::ClickEvent, $extractpages)
$WPFFile1PageSelection.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $CheckUseAsIs)

$WPFInsertselectfile2.AddHandler([System.Windows.Controls.Button]::ClickEvent, $insert_selectfile2)
$WPFInsert_sourcefile2.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFView_Insert_sourcefile2.AddHandler([System.Windows.Controls.Button]::ClickEvent, $viewfile)
$WPFRemoveInsertFile2.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFShowPageHelp1.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Pages_Help)
$WPFInsertGoFile2.AddHandler([System.Windows.Controls.Button]::ClickEvent, $copypages)
$WPFFile2PageSelection.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $CheckUseAsIs)

$WPFextractcopy_extract.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $CheckedEventHandler)
$WPFextractcopy_copy.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $CheckedEventHandler)
$WPFCopyAsTyped_AllPages.AddHandler([System.Windows.Controls.RadioButton]::ClickEvent, $AllPagesEventHandler)
$WPFExtractAsTyped_AllPages.AddHandler([System.Windows.Controls.RadioButton]::ClickEvent, $AllPagesEventHandler)
$WPFSinglePages.AddHandler([System.Windows.Controls.RadioButton]::ClickEvent, $SinglePagesEventHandler)


#Tab: Merge
$WPFmergegrid.Children | Where {
    $_ -is [System.Windows.Controls.Button] -AND $_.name.substring(0,([int]$_.name.length - 1)) -eq "selectmergefile"
} | foreach {
$_.AddHandler([System.Windows.Controls.Button]::ClickEvent, $selectmergefile)
}
$WPFmergegrid.Children | Where {
    $_ -is [System.Windows.Controls.Button] -AND $_.name.substring(0,([int]$_.name.length - 1)) -eq "removemergefile"
} | foreach {
$_.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
}
$WPFmergegrid.Children | Where {
    $_ -is [System.Windows.Controls.Button] -AND $_.name.substring(0,5) -eq "view_"
} | foreach {
$_.AddHandler([System.Windows.Controls.Button]::ClickEvent, $viewfile)
}
$WPFmergegrid.Children | Where {
    $_ -is [System.Windows.Controls.RadioButton] -AND $_.name.substring(0,([int]$_.name.length - 2)) -eq "RB"
} | foreach {
$_.AddHandler([System.Windows.Controls.Button]::ClickEvent, $mergeordercheck)
}
$WPFmergegrid.Children | Where {
    $_ -is [System.Windows.Controls.Primitives.TextBoxBase] -AND $_.name.substring(0,([int]$_.name.length - 1)) -eq "mergefile"
} | foreach {
$_.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::TextChangedEvent, $mergefileleave)
}
$WPFMergego.AddHandler([System.Windows.Controls.Button]::ClickEvent, $mergethefiles)
$WPFMergefolderfiles.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Mergefolderoffiles)
$WPFmultimergefolderselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Selectmergemultifolder)
$WPFremovemultimergefolder.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)

#Tab: Rotate
$WPFselectrotatefile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $SelectRotateFile)
$WPFselectrotatefile.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFview_rotatefilepath.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ViewFile)
$WPFremoverotatefile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFrotatedocument.AddHandler([System.Windows.Controls.Checkbox]::CheckedEvent, $RotateAllPages)
$WPFrotateGo.AddHandler([System.Windows.Controls.Button]::ClickEvent, $rotatepages)
$WPFShowPageHelp2.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Pages_Help)

#Tab: Overlays
$WPFselectoverlayfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $SelectOverlayFile)
$WPFoverlayfilepath.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFview_overlayfilepath.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ViewFile)
$WPFremoveoverlayfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFoverlayGo.AddHandler([System.Windows.Controls.Button]::ClickEvent, $OverUnderLays)

#Tab: Multifile
$WPFmultifilefolderselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Selectmultifolder)
$WPFmultifilefolderoutputselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Selectmultifolder)
$WPFmultifilefolderpath.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFmultifilefolderoutputpath.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFMultiInsertsourcefile.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFremovemultifilefolder.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFremovemultifilefolderoutput.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFselectmultifile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $MultifileSelectfile)
$WPFremovemultifile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)
$WPFview_MultiInsertsourcefile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ViewFile)
$WPFMultifileOverwrite.AddHandler([System.Windows.Controls.Button]::ClickEvent, $MultiFileOverwrite)
$WPFMultifilerename.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Multifilerename)
$WPFShowPageHelp4.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Pages_Help)

$WPFmultifileinsert.AddHandler([System.Windows.Controls.Button]::ClickEvent, $CheckedMultiFileEventHandler)
$WPFmultifilewatermark.AddHandler([System.Windows.Controls.Button]::ClickEvent, $CheckedMultiFileEventHandler)
$WPFmultiinsertlocation_after.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $Checkedmultiinsertlocation_after)
$WPFMultiInsertLocation_Start.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $Checkedmultiinsertlocation_after)
$WPFMultiInsertLocation_End.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $Checkedmultiinsertlocation_after)
$WPFMultiinsertlocation_before.AddHandler([System.Windows.Controls.RadioButton]::CheckedEvent, $Checkedmultiinsertlocation_after)
$WPFMultiFilePageSelection.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $CheckUseAsIs)
$WPFmultifilego.AddHandler([System.Windows.Controls.Button]::ClickEvent,$MultiFileActions)

#Tab: Attachments
$WPFselectattachmentfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $attachment_selectfile) #done
$WPFRemoveattachmentfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection)  #done
$WPFattachmentfile.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFview_attachmentfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ViewFile)
$WPFattachmentfolderselect.AddHandler([System.Windows.Controls.Button]::ClickEvent, $Selectattachmentfolder)
$WPFRemoveattachmentfolder.AddHandler([System.Windows.Controls.Button]::ClickEvent, $removefileselection) 
$WPFattachmentfolderpath.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::Textchangedevent, $recheckfile)
$WPFattachmentsgo.AddHandler([System.Windows.Controls.Button]::ClickEvent,$AttachmentActions)
$WPFremoveattachments.AddHandler([System.Windows.Controls.Button]::ClickEvent, $OnlyRemoveattachments)
$WPFAttachmentListView.AddHandler([System.Windows.Controls.ListView]::SelectionChangedEvent, $Selectedattachment)
$WPFExtractAttachments.AddHandler([System.Windows.Controls.Button]::ClickEvent,$ExtractTheAttachment)

#Tab: Help
$WPFhelpbackbutton.AddHandler([System.Windows.Controls.Button]::ClickEvent, $tabback)

#tab: log
$WPFLogClearButton.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClearLog)
$WPFLogCopyToClipboard.AddHandler([System.Windows.Controls.Button]::ClickEvent, $CopyLog)

#Tab: About
$WPFhelpqpdfdocs.AddHandler([System.Windows.Controls.Button]::ClickEvent, $gotolink)
$WPFhelpapachelicence.AddHandler([System.Windows.Controls.Button]::ClickEvent, $gotolink)
$WPFhelpfeedback.AddHandler([System.Windows.Controls.Button]::ClickEvent, $gotolink)
$WPFhelpfeedback_bar.AddHandler([System.Windows.Controls.Button]::ClickEvent, $gotolink)

#Popup

$WPFClosePopup_settings.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_insert.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_merge.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_rotate.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_watermark.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_multifile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_message.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)
$WPFClosePopup_attachment.AddHandler([System.Windows.Controls.Button]::ClickEvent, $ClosePopupHandler)

#$WPFjobdoneshowfile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $JobDoneShowFileHandler)
$WPFjobdoneshowfolder.AddHandler([System.Windows.Controls.Button]::ClickEvent, $JobDoneShowFolderHandler)

$WPFHelpPopupsettings.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopupInsert.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopupmerge.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopuprotate.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopupwatermark.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopupmultifile.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
$WPFHelpPopupattachment.AddHandler([System.Windows.Controls.Button]::ClickEvent, $PopupHandler)
<#
$WPFDraggy.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::DragEnterEvent, $DraggyOne)
$WPFDraggy.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::DragOverEvent, $DraggyOne)
$WPFDraggy.AddHandler([System.Windows.Controls.Primitives.TextBoxBase]::DragLeaveEvent, $DraggyOne)
#$WPFDraggy | get-member -membertype method -force -name Add_*
#>

# ------------------------ Assign actions to form components.

#---------------------- Dialog Resources Required

[System.Reflection.Assembly]::LoadWithPartialName('presentationframework') | out-null
[System.Reflection.Assembly]::LoadWithPartialName("System.windows.forms") | Out-Null

# Mahapps Library
[System.Reflection.Assembly]::LoadFrom("$PSScriptRoot\assembly\MahApps.Metro.dll")       | out-null
[System.Reflection.Assembly]::LoadFrom("$PSScriptRoot\assembly\System.Windows.Interactivity.dll") | out-null

#$folderName = (New-Object -TypeName System.Windows.Forms.FolderBrowserDialog)
$ChooseFile = (New-Object -TypeName System.Windows.Forms.OpenFileDialog)

#Ensure everything is reset now.
CleanGlobals

#---------------------- Define aliases
$WrappedCommand = { 
    try { -not (Test-Path @PSBoundParameters) } catch { throw $_ }
}

# define your new function using the details above
$Function:notexists = '{0}param({1}) {2}' -f $Binding,$Params,$WrappedCommand
#Get-Alias -Name exists | out-null
If (Test-Path Alias:\exists) {Remove-Item Alias:\exists}
If (Test-Path Alias:exists) {Remove-Item Alias:exists} 
New-Alias -Name exists -Value test-path -Scope Global

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class SFW {
    [DllImport("user32.dll")]
    [return: MarshalAs(UnmanagedType.Bool)]
    public static extern bool SetForegroundWindow(IntPtr hWnd);
}
"@

#===========================================================================
# setup merge radiobuttons
#===========================================================================

    UnCheckRadioButtons # unsets them all
    EnableDisableRadioButtons # disables them all

#----------------------  Splash Screen
#########################################################################
#                        Add shared_assemblies                          #
#########################################################################


#[System.Reflection.Assembly]::LoadWithPartialName('presentationframework') | out-null
# Mahapps Library
#[System.Reflection.Assembly]::LoadFrom("$PSScriptRoot\assembly\MahApps.Metro.dll")       | out-null
#[System.Reflection.Assembly]::LoadFrom("$PSScriptRoot\assembly\System.Windows.Interactivity.dll") | out-null

#########################################################################
#                            Splash Screen                              #
#########################################################################
function close-SplashScreen (){
    $hash.window.Dispatcher.Invoke("Normal",[action]{ $hash.window.close() })
    $Pwshell.EndInvoke($handle) | Out-Null
    #$runspace.Close() | Out-Null
    
}
function Start-SplashScreen{
    $Pwshell.Runspace = $runspace
    $script:handle = $Pwshell.BeginInvoke() 
}

    $Pwshell = [PowerShell]::Create()

    $runspace = [runspacefactory]::CreateRunspace()
    $runspace.ApartmentState = "STA"
    $Runspace.ThreadOptions = "ReuseThread"
    $runspace.Open()
    $hash = [hashtable]::Synchronized(@{})
    $runspace.SessionStateProxy.SetVariable("hash",$hash) 
    $splashlogo = ""

    # xmlns:Controls="clr-namespace:MahApps.Metro.Controls;assembly=MahApps.Metro"

    $Pwshell.AddScript({ 
        Param (
        [string]$logopath,
		[string]$version
    )
    $xml = [xml]@"
     <Window
	xmlns:Controls="http://metro.mahapps.com/winfx/xaml/controls"
	xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
	xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
	x:Name="WindowSplash" Title="SplashScreen" WindowStyle="None" WindowStartupLocation="CenterScreen"
	Background="#FF6200" ShowInTaskbar ="true" 
	Width="600" Height="350" ResizeMode = "NoResize" >
	
	<Grid>
		<Grid.RowDefinitions>
            <RowDefinition Height="70"/>
            <RowDefinition/>
        </Grid.RowDefinitions>
		
		<Grid Grid.Row="0" x:Name="Header" >	
			<StackPanel Orientation="Horizontal" HorizontalAlignment="Left" VerticalAlignment="Stretch" Margin="20,10,0,0">       
				<Image x:Name="Logo" RenderOptions.BitmapScalingMode="Fant" HorizontalAlignment="Left" Margin="0,0,0,0" Width="60" Height="60" VerticalAlignment="Top" /> 
			    <Label Content="PDF Tool" Margin="5,0,0,0" Foreground="White" Height="50"  FontSize="30"/>
			</StackPanel> 
		</Grid>
        <Grid Grid.Row="1" >
		 	<StackPanel Orientation="Vertical" HorizontalAlignment="Center" VerticalAlignment="Center" Margin="5,5,5,5">
				<Label x:Name = "LoadingLabel"  Foreground="White" HorizontalAlignment="Center" VerticalAlignment="Center" FontSize="24" Margin = "0,0,0,0"/>
				<Label Content = "This tool is provided as-is and with no warranty or guarantee of any kind"  Foreground="White" HorizontalAlignment="Center" VerticalAlignment="Center" FontSize="14" Margin = "0,0,0,0"/>
				<Label Content = "Use at your own risk."  Foreground="White" HorizontalAlignment="Center" VerticalAlignment="Center" FontSize="14" Margin = "0,0,0,0"/>
				<Label Content = "See the 'About' tab for feedback details."  Foreground="White" HorizontalAlignment="Center" VerticalAlignment="Center" FontSize="14" Margin = "0,0,0,0"/>
				<Controls:MetroProgressBar IsIndeterminate="True" Foreground="White" HorizontalAlignment="Center" Width="350" Height="20"/>
			</StackPanel>	
        </Grid>
	</Grid>
		
</Window> 
"@
 
	$reader = New-Object System.Xml.XmlNodeReader $xml
    $hash.window = [Windows.Markup.XamlReader]::Load($reader)
    $hash.LoadingLabel = $hash.window.FindName("LoadingLabel")
    $hash.Logo = $hash.window.FindName("Logo")

    #$uri = new-object system.uri($logopath)
    #$imagesource = new-object System.Windows.Media.Imaging.BitmapImage $uri 

    $splashlogo = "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"

    $imagesource = New-Object System.Windows.Media.Imaging.BitmapImage
    $imagesource.BeginInit()
    $imagesource.StreamSource = [System.IO.MemoryStream][System.Convert]::FromBase64String($splashlogo)
    $imagesource.EndInit()
    $imagesource.Freeze()
    #$thisistheimage.source = $bitmap

    $hash.Logo.Source = $imagesource

    $hash.LoadingLabel.Content= "PDF Tool $version is loading"  
    $hash.window.ShowDialog() 
    
}) | Out-Null
#$PwShell.AddArgument("$PSScriptRoot\resources\powershell64x64.png") | Out-Null
#changed to root for simplicity.
$PwShell.AddArgument("$PSScriptRoot\powershell64x64.png") | Out-Null
$PwShell.AddArgument("$version") | Out-Null

# Set up an event handler for when the invocation state of the runspace changes.
# Note: Register-ObjectEvent with -Action returns an event-job object, which
#       we don't need in this case.
$null = Register-ObjectEvent -InputObject $PwShell -EventName InvocationStateChanged -Action {
  param([System.Management.Automation.PowerShell] $ps)

  # NOTE: Use $EventArgs.InvocationStateInfo, not $ps.InvocationStateInfo, 
  #       as the latter is updated in real-time, so for a short-running script
  #       the state may already have changed since the event fired.
  $state = $EventArgs.InvocationStateInfo.State

  #Write-Host "Invocation state: $state"
  if ($state -in 'Completed', 'Failed') {
    # Dispose of the runspace.
    if($global:debug) {	
        updateStatus "statustext_log" "Startup Cleanup: NOTE: Disposing of Splashscreen process."			
	}
    $ps.Runspace.Dispose()
    # Note: If the runspace produces *no* output, and you don't
    #       to reuse the $PowerShell / $ps instance later, you
    #       can call $ps.Dispose() right here.
    # Speed up resource release by calling the garbage collector explicitly.
    # Note that this will pause *all* threads briefly.
    [GC]::Collect()
  }      

}

function Paint-FocusBorder([System.Windows.Forms.Control]$control) {
    # get the parent control (usually the form itself)
    $parent = $control.Parent
    $parent.Refresh()
    if ($control.Focused) {
        $control.BackColor = "LightBlue"
        $pen = [System.Drawing.Pen]::new('Red', 2)
    }
    else {
        $control.BackColor = "White"
        $pen = [System.Drawing.Pen]::new($parent.BackColor, 2)
    }
    $rect = [System.Drawing.Rectangle]::new($control.Location, $control.Size)
    $rect.Inflate(1,1)
    $parent.CreateGraphics().DrawRectangle($pen, $rect)
}

function generateform () {
    #===========================================================================
    #---------------------- Load WPF Form
    #===========================================================================
    #write-host "To show the form, run the following" -ForegroundColor Cyan

<#
$mergegrid = $WPFmergegrid.Children | Where {
    $_.groupname.length -gt 0 -AND $_.groupname.substring(0,([int]$_.groupname.length - 1)) -eq "groupbox"
} | foreach {
    write-host $_.groupname.substring(0,([int]$_.groupname.length - 1))
}

$mergegrid = $WPFmergegrid.Children | Where {
    $_.groupname.substring($_.groupname.length-1) -eq "groupbox"
} | foreach {
    $_.Isenabled = $false
}
#>
<#
<$mergegrid1 = $Form.Content.Children | Where {
    $_ -is [System.Windows.Controls.grid] -AND $This.Name  -eq "topgrid" # $_.Name
}
$mergegrid2 = $mergegrid1.Children | Where {
    $_ -is [System.Windows.Controls.tabcontrol] -AND $This.Name  -eq "maintabs" # $_.Name
}
$mergegrid.items
#>
<#$Form.Add_ContentRendered({    
    formloaded   
})
#>

    $Form.topmost = $true # bring pdftool the the front on the screen.
    $Form.Activate() | Out-Null # show the window on top of current windows - good idea.
    $null = $Form.ShowDialog()	
    # clean-up
    $form.close()

    #---------------------- Clean Resources

    [System.Windows.Forms.OpenFileDialog]$ChooseFile = $null
#    [System.Windows.Forms.FolderBrowserDialog]$foldername = $null

    #$Form.ShowDialog() | out-null

}

Start-SplashScreen

try {
    sleep 2
    close-SplashScreen
    generateform
}
catch{
    $ErrorMessage = $_.Exception.Message
    Write-Host $ErrorMessage
} finally {
    CleanGlobals
}

