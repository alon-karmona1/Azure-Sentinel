#Requires -Version 7.0
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '..\common\commonFunctions.ps1')

function Test-ConnectorTitle($folder, $title, $expected) {
    $global:baseMainTemplate = @{ variables = [pscustomobject]@{}; resources = @() }
    $global:baseCreateUiDefinition = @{ parameters = @{ steps = @() } }
    $global:connectorCounter = 1
    $global:DependencyCriteria = @()
    $contentToImport = [pscustomobject]@{ Name = $title; 'Data Connectors' = @('Sample.json') }
    $rawData = '{"id":"Sample","title":"Sample","graphQueries":[],"dataTypes":[],"sampleQueries":[]}'
    GetDataConnectorMetadata -file 'Sample.json' -solutionName $folder
    $text = $global:baseCreateUiDefinition.parameters.steps[0].elements[0].options.text
    if (!$text.StartsWith("This Solution installs the data connector for $expected. You can get $expected custom log data")) {
        throw "Unexpected connector text for ${folder}: $text"
    }
}

Test-ConnectorTitle 'Microsoft Defender for Cloud' 'Microsoft Defender - Cloud Security' 'Microsoft Defender - Cloud Security'
Test-ConnectorTitle 'Microsoft Defender for Cloud' '' 'Microsoft Defender for Cloud'
Test-ConnectorTitle 'Other' 'Different title' 'Other'
