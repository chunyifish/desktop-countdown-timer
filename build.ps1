$ErrorActionPreference = 'Stop'
$output = Join-Path $PSScriptRoot '倒數計時器.exe'
$options = New-Object System.CodeDom.Compiler.CompilerParameters
$options.GenerateExecutable = $true
$options.OutputAssembly = $output
$options.CompilerOptions = '/target:winexe'
$options.ReferencedAssemblies.AddRange([string[]]@(
    'System.dll'
    'System.Core.dll'
    'System.Windows.Forms.dll'
    [System.Management.Automation.PowerShell].Assembly.Location
))
$options.EmbeddedResources.Add((Join-Path $PSScriptRoot 'countdown.ps1')) | Out-Null

$source = @'
using System;
using System.IO;
using System.Management.Automation;
using System.Management.Automation.Runspaces;
using System.Reflection;
using System.Threading;
using System.Windows.Forms;

public static class Countdown
{
    [STAThread]
    public static void Main()
    {
        try
        {
            using (var reader = new StreamReader(Assembly.GetExecutingAssembly().GetManifestResourceStream("countdown.ps1")))
            using (var runspace = RunspaceFactory.CreateRunspace())
            using (var shell = PowerShell.Create())
            {
                runspace.ApartmentState = ApartmentState.STA;
                runspace.ThreadOptions = PSThreadOptions.UseCurrentThread;
                runspace.Open();
                shell.Runspace = runspace;
                shell.AddScript("$ErrorActionPreference = 'Stop'\n" + reader.ReadToEnd()).Invoke();
            }
        }
        catch (Exception error)
        {
            MessageBox.Show(error.Message, "倒數計時器", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
'@

Add-Type -TypeDefinition $source -CompilerParameters $options
Get-Item -LiteralPath $output
