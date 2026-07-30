#Pegar o diretorio atual
$scriptDirectory= Split-Path -Path $MyInvocation,.MyCommand.Definition -Parent  

#Arquivo de saida com todos os scripts sql
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"

#Verifique se o arquivo ja exite, se existir deleta
if(Test-Path $outputFile){
    Remove-Item $outputFile
}

#Pega o conteudo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name

#Concatena arquivos
foreach($file in $sqlFiles){
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath $outputFile
}

Write-Host "Todos Arquivos foram combinados em $outputFile"