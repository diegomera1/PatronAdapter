#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export DOTNET_NOLOGO=1 DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_GENERATE_ASPNET_CERTIFICATE=false
case "$(dotnet --version)" in
    10.*) ;;
    *) echo 'Use the .NET 10 SDK' >&2; exit 2 ;;
esac
count=0
dotnet build Adaptador/Adaptador/Adaptador.csproj --configuration Release --nologo --verbosity quiet

function check_scenario() {
    local title="$1" exit_expected="$2" input="$3" executable="$4" count_args="$5"
    shift 5
    local status=0 output needle
    # Bash 3.2 with nounset rejects an empty array expansion.
    # Pass the first N arguments as-is, then check the remaining strings.
    if (( count_args < 0 || count_args > $# )); then
        printf 'Invalid scenario definition: %s\n' "$title" >&2
        return 1
    fi
    if (( count_args )); then
        output=$(printf '%s' "$input" | dotnet "$executable" "${@:1:$count_args}" 2>&1) || status=$?
        shift "$count_args"
    else
        output=$(printf '%s' "$input" | dotnet "$executable" 2>&1) || status=$?
    fi
    if [[ "$status" != "$exit_expected" ]]; then
        printf '%s failed. Expected exit %s, observed %s\n%s\n' "$title" "$exit_expected" "$status" "$output" >&2
        return 1
    fi
    for needle in "$@"; do
        if [[ "$output" != *"$needle"* ]]; then
            printf '%s failed. Expected %s\n%s\n' "$title" "$needle" "$output" >&2
            return 1
        fi
    done
    count=$((count + 1))
    printf 'PASS %s\n' "$title"
}
check_scenario 'adapter 11' 0 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 0 'Suma directa y adaptada = 11'
check_scenario 'adapter -5' 0 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 2 -8 3 'Suma directa y adaptada = -5'
check_scenario 'adapter 7' 0 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 2 4 3 'Suma directa y adaptada = 7'
check_scenario 'adapter 0' 0 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 2 -5 5 'Suma directa y adaptada = 0'
check_scenario 'reject 2147483647 1' 2 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 2 2147483647 1 'Entrada inválida.'
check_scenario 'reject 7' 2 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 1 7 'Entrada inválida.'
check_scenario 'reject a 1' 2 '' Adaptador/Adaptador/bin/Release/net10.0/Adaptador.dll 2 a 1 'Entrada inválida.'
printf "Checked %d scenarios.\n" "$count"
