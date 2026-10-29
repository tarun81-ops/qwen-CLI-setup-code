$ErrorActionPreference = 'Stop'

$envFile = Join-Path $PSScriptRoot '.env'
if (-not (Test-Path -LiteralPath $envFile -PathType Leaf)) {
    throw "Missing $envFile. Create it with OPENROUTER_API_KEY=your_openrouter_key."
}

$keyLine = Get-Content -LiteralPath $envFile |
    Where-Object { $_ -match '^\s*OPENROUTER_API_KEY\s*=' } |
    Select-Object -Last 1

if (-not $keyLine) {
    throw "No OPENROUTER_API_KEY entry found in $envFile."
}

$apiKey = ($keyLine -replace '^\s*OPENROUTER_API_KEY\s*=\s*', '').Trim()
if ($apiKey.Length -ge 2 -and $apiKey[0] -eq $apiKey[$apiKey.Length - 1] -and $apiKey[0] -in @('"', "'")) {
    $apiKey = $apiKey.Substring(1, $apiKey.Length - 2)
}
if (-not $apiKey -or $apiKey -match '^(your[_ -].*|replace[_ -].*)$') {
    throw "OPENROUTER_API_KEY in $envFile is empty or still a placeholder."
}

if (-not (Get-Command qwen -ErrorAction SilentlyContinue)) {
    throw 'Qwen Code CLI is not installed or not on PATH. Install it with: npm install -g @qwen-code/qwen-code'
}

$previousOpenAiKey = $env:OPENAI_API_KEY
$env:OPENAI_API_KEY = $apiKey
$apiKey = $null
$model = 'nvidia/nemotron-3-ultra-550b-a55b:free'
try {
    & qwen --auth-type openai --openai-base-url 'https://openrouter.ai/api/v1' --model $model @args
    $exitCode = $LASTEXITCODE
}
finally {
    if ($null -eq $previousOpenAiKey) {
        Remove-Item Env:OPENAI_API_KEY -ErrorAction SilentlyContinue
    }
    else {
        $env:OPENAI_API_KEY = $previousOpenAiKey
    }
}

$global:LASTEXITCODE = $exitCode
