$script:PREREQUISITS=$true


function CheckPrerequisits
{
  param (
    [Parameter(Mandatory=$true)]
    [string[]]$pre
  )
  foreach ($p in $pre)
  {
    Get-Command -ErrorAction SilentlyContinue $p *>$null
    if (! $?)
    {
      Write-Host "ERR: $p is not installed" -ForegroundColor Red
      $script:PREREQUISITS=$false
    }
  }
}
CheckPrerequisits docker, minikube, kubectl

if (! $script:PREREQUISITS)
{
  Exit 1
}


$ARCH=docker version -f "{{.Client.Arch}}"
# amd64
# arm64

if ($ARCH -ne "amd64" -and $ARCH -ne "arm64")
{
  Write-Host "ERR: $ARCH is unsupported" -ForegroundColor Red
  Exit 1
}

try
{
  docker build --build-arg TARGETARCH="$ARCH" -t app .

  minikube image load app:latest

  kubectl apply -f deployment.yaml

  kubectl apply -f service.yaml

  kubectl port-forward svc/rest-svc 8080:8080
} catch
{
  Write-Host "ERROR" -ForegroundColor Red
  Exit 1
}
