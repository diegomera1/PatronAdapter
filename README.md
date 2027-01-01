# Adapter pattern in C#

Study exercise · C# · .NET 10 · [Español](README.es.md)

A client calls a two-integer interface. The adapter packs the arguments into an array for a legacy calculator and converts the result with checked arithmetic. Each run compares both implementations on the same inputs.

## Reproduce locally

Use the .NET 10 SDK and Bash. The first command builds in Release mode with warnings as errors and checks 7 scenarios. It uses only the SDK and runs without network access. The remaining commands start the individual programs.

```sh
bash scripts/check.sh
dotnet run --project Adaptador/Adaptador/Adaptador.csproj -c Release
```

The default pair 5 and 6 gives 11. Append -- -8 3 to the run command to obtain -5.

**Local verification · 2027-01-01 UTC.** All 7 scenarios passed in an isolated Linux ARM64 container using .NET SDK 10.0.405, with networking disabled. The script checks actual process output and exit status.

This script was also verified on macOS ARM64 with the system Bash 3.2 and .NET SDK 10.0.405. An earlier Linux-only check missed how Bash 3.2 handles an empty argument array. The runner now calls the program without arguments explicitly when a scenario sends only standard input. The same scenarios were rerun on both systems.

## Try it yourself

When would a simple conversion function be clearer than an interface?

The default branch preserves the original work. This review branch contains an AI-assisted revision of the code, examples and tests. The console messages are in Spanish. Test fixtures are synthetic.
