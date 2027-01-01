# Patrón adaptador en C#

Ejercicio de estudio · C# · .NET 10 · [English](README.md)

El cliente usa una interfaz que recibe dos enteros. El adaptador empaqueta ambos en un arreglo y convierte el resultado con control de desbordamiento. Cada ejecución compara las dos implementaciones con los mismos argumentos.

## Prueba local

Usa el SDK de .NET 10 y Bash. El primer comando compila en Release, trata los avisos como errores y comprueba 7 casos. Solo requiere el SDK y funciona sin red. Los demás comandos inician cada programa.

```sh
bash scripts/check.sh
dotnet run --project Adaptador/Adaptador/Adaptador.csproj -c Release
```

Con 5 y 6 el resultado es 11. Añade -- -8 3 al comando para obtener -5.

**Verificación local · 2027-01-01 UTC.** Pasaron los 7 casos en Linux ARM64 con .NET SDK 10.0.405 y la red deshabilitada. El script comprueba el texto de salida y el código de retorno de cada proceso.

El mismo script pasó en macOS ARM64 con Bash 3.2 del sistema y .NET SDK 10.0.405. La primera prueba en Linux no detectó el comportamiento de Bash 3.2 ante un arreglo vacío de argumentos. El guion ahora distingue una ejecución sin argumentos de otra con parámetros. Se repitieron los mismos casos en los dos sistemas.

## Para practicar

¿Cuándo sería más clara una función de conversión que una interfaz?

La rama principal conserva el original. Esta rama de revisión actualiza el programa, los ejemplos y las pruebas con asistencia de IA. La consola está en español y los ejemplos usan datos ficticios.
