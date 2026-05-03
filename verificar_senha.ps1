<# 
	verificar_senha.ps1
	03/05/2026 - 14:47
	Yuri
#>

function Test-PasswordStrength {
    param([string]$Password)

    $LengthReq = 8
    $CriteriaMet = 0

    # 1. Verificar tamanho
    if ($Password.Length -ge $LengthReq) { $CriteriaMet++ }

    # 2. Buscar por maiúsculas [A-Z]
    if ($Password -cmatch '[A-Z]') { $CriteriaMet++ }

    # 3. Buscar por minúsculos [a-z]
    if ($Password -cmatch '[a-z]') { $CriteriaMet++ }

    # 4. Buscar por números [0-9]
    if ($Password -match '[0-9]') { $CriteriaMet++ }

    # 5. Buscar por caracteres especiais
    if ($Password -match '[!@#\$%^&*()_+={}\[\]:;"''<>,.?/|\\~`-]') { $CriteriaMet++ }

    # Avaliação (O padrão requer Tamanho + 3 das 4 categorias)
    if ($Password.Length -ge $LengthReq -and $CriteriaMet -ge 4) {
        Write-Host "Senha forte" -ForegroundColor Green
    } elseif ($CriteriaMet -ge 3) {
        Write-Host "Senha mediana" -ForegroundColor Yellow
    } else {
        Write-Host "Senha fraca" -ForegroundColor Red
    }
}

$inputPwd = Read-Host "Entre com a senha a ser testada" -AsSecureString
# Converte a string segura para texto puro para testes com expressões regulares
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($inputPwd)
$plainPwd = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

Test-PasswordStrength -Password $plainPwd
