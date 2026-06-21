param(
    [string]$Javac = "C:\Program Files\Eclipse Adoptium\jdk-21.0.7.6-hotspot\bin\javac.exe",
    [string]$TaczBase = "C:\Users\Hart_GS\Documents\_tacz_merge",
    [string]$DeployDir = ""
)

$BASE = Split-Path -Parent $MyInvocation.MyCommand.Path
$COMPILED = "$BASE\compiled"

if (Test-Path $COMPILED) { Remove-Item -Recurse -Force $COMPILED }
New-Item -ItemType Directory -Path $COMPILED | Out-Null

$SRCS = @(
    "$BASE\merged_src\com\taczfriendlyfix\TaczFriendlyFix.java",
    "$BASE\merged_src\com\taczfriendlyfix\mixin\EntityUtilMixin.java"
)
$CP = "$TaczBase\classpath_dir;$TaczBase\classpath_dir\tacz.jar"

Write-Host "Compiling..."
$result = & $Javac -proc:none -encoding UTF-8 -source 17 -target 17 -d $COMPILED -cp $CP $SRCS 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed!" -ForegroundColor Red
    Write-Host $result
    exit $LASTEXITCODE
}
Write-Host "Compilation OK" -ForegroundColor Green

Write-Host "Assembling JAR..."
$outJars = @("$BASE\TaczFriendlyFix-1.0.0.jar")
if ($DeployDir) { $outJars += "$DeployDir\TaczFriendlyFix-1.0.0.jar" }

python3 -c @"
import zipfile, os, json
base = '$BASE'.replace('\\', '/')
compiled = os.path.join(base, 'compiled')
pack = json.dumps({'pack': {'description': {'text': 'tacz_friendly_fix resources'}, 'pack_format': 15}}, indent=2)
jpaths = ['$(($outJars -replace "\\", "/") -join "','")'.split("','")]
for jpath in jpaths:
    with zipfile.ZipFile(jpath, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('pack.mcmeta', pack.encode('utf-8'))
        z.write(os.path.join(base, 'META-INF', 'mods.toml'), 'META-INF/mods.toml')
        z.write(os.path.join(base, 'manifest.txt'), 'META-INF/MANIFEST.MF')
        for root, dirs, files in os.walk(compiled):
            for f in files:
                z.write(os.path.join(root, f), os.path.relpath(os.path.join(root, f), compiled))
        z.write(os.path.join(base, 'tacz_friendly_fix.mixins.json'), 'tacz_friendly_fix.mixins.json')
    print(f'JAR: {os.path.basename(jpath)} -> {os.path.getsize(jpath)} bytes')
"@

Write-Host "Done! Restart game to test." -ForegroundColor Green
