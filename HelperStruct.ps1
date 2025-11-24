param(
    [Parameter(Mandatory = $true)]
    [string]$Name,
    [Parameter(Mandatory = $true)]
    [string]$ApiName
)

# Ruta base donde está la carpeta Controller
$basePath = Join-Path -Path (Get-Location) -ChildPath "Controllers"
$basePathProvider = Join-Path -Path (Get-Location) -ChildPath "Business"
$basePathService = Join-Path -Path (Get-Location) -ChildPath "Services"

# Crear la carpeta si no existe
if (-not (Test-Path $basePath)) {
    New-Item -ItemType Directory -Path $basePath | Out-Null
}
if (-not (Test-Path $basePathProvider)) {
    New-Item -ItemType Directory -Path $basePathProvider | Out-Null
}
if (-not (Test-Path $basePathService)) {
    New-Item -ItemType Directory -Path $basePathService | Out-Null
}

# Crear la subcarpeta con el nombre del parámetro Controller
$subFolderController = Join-Path -Path $basePath -ChildPath $Name
if (-not (Test-Path $subFolderController)) {
    New-Item -ItemType Directory -Path $subFolderController | Out-Null
}
$subFolderProvider = Join-Path -Path $basePathProvider -ChildPath $Name
if (-not (Test-Path $subFolderProvider)) {
    New-Item -ItemType Directory -Path $subFolderProvider | Out-Null
}
$subFolderProviderAbs = Join-Path -Path $subFolderProvider -ChildPath "Abstract"
if (-not (Test-Path $subFolderProviderAbs)) {
    New-Item -ItemType Directory -Path $subFolderProviderAbs | Out-Null
}
$subFolderService = Join-Path -Path $basePathService -ChildPath $Name
if (-not (Test-Path $subFolderService)) {
    New-Item -ItemType Directory -Path $subFolderService | Out-Null
}
$subFolderServiceAbs = Join-Path -Path $subFolderService -ChildPath "Abstract"
if (-not (Test-Path $subFolderServiceAbs)) {
    New-Item -ItemType Directory -Path $subFolderServiceAbs | Out-Null
}

# Crear el fichero <Nombre>Controller.cs dentro de la subcarpeta
$fileName = "$Name" + "Controller.cs"
$filePath = Join-Path -Path $subFolderController -ChildPath $fileName

if (-not (Test-Path $filePath)) {
    $content = @"
using ${ApiName}.Business.${Name}.Abstract;

namespace ${ApiName}.Controllers.${Name}
{
    public class ${Name}Controller : BaseController
    {
        private readonly ILogger<${Name}Controller> logger;
        private readonly I${Name}Provider provider;

        public ${Name}Controller(I${Name}Provider provider,
            ILogger<${Name}Controller> logger)
        {
            this.provider = provider;
            this.logger = logger;
        }
    }
}
"@
    Set-Content -Path $filePath -Value $content
}

# Crear el fichero <Nombre>Provider.cs dentro de la subcarpeta Business/<Nombre>
$fileNameProvider = "$Name" + "Provider.cs"
$filePathPro = Join-Path -Path $subFolderProvider -ChildPath $fileNameProvider
if (-not (Test-Path $filePathPro)) {
        $content = @"
using ${ApiName}.Business.${Name}.Abstract;
using ${ApiName}.Services.${Name}.Abstract;

namespace ${ApiName}.Business.${Name}
{
    public class ${Name}Provider : I${Name}Provider 
    {
        private readonly I${Name}Service service;
        private readonly IConfiguration config;
        private readonly ILogger<${Name}Provider> logger;

        public ${Name}Provider(I${Name}Service service, IConfiguration config, ILogger<${Name}Provider> logger)
        {
            this.service = service;  
            this.config = config;
            this.logger = logger;
        }
    }
}
"@
    Set-Content -Path $filePathPro -Value $content
}
# Crear el fichero I<Nombre>Provider.cs dentro de la subcarpeta Business/<Nombre>/Abstract
$fileNameProviderInt = "I${Name}Provider.cs"
$filePathProAbs = Join-Path -Path $subFolderProviderAbs -ChildPath $fileNameProviderInt
if (-not (Test-Path $filePathProAbs)) {
    $content = @"
namespace ${ApiName}.Business.${Name}.Abstract
{
    public interface I${Name}Provider
    {
    }
}
"@
    Set-Content -Path $filePathProAbs -Value $content
}

# Crear el fichero <Nombre>Service.cs dentro de la subcarpeta Services/<Nombre>
$fileNameService = "$Name" + "Service.cs"
$filePathSer = Join-Path -Path $subFolderService -ChildPath $fileNameService
if (-not (Test-Path $filePathSer)) {
    $content = @"
using ${ApiName}.Services.${Name}.Abstract;

namespace ${ApiName}.Services.${Name}
{
    public class ${Name}Service : I${Name}Service 
    {
    }
}
"@
    Set-Content -Path $filePathSer -Value $content
}

# Crear el fichero I<Nombre>Service.cs dentro de la subcarpeta Services/<Nombre>/Abstract
$fileNameServiceInt = "I${Name}Service.cs"
$filePathSerAbs = Join-Path -Path $subFolderServiceAbs -ChildPath $fileNameServiceInt
if (-not (Test-Path $filePathSerAbs)) { 
    $content = @"
namespace ${ApiName}.Services.${Name}.Abstract
{
    public interface I${Name}Service
    {
    }
}
"@
    Set-Content -Path $filePathSerAbs -Value $content
}

Write-Host "Estructura de carpetas y archivos creada para '$Name'."