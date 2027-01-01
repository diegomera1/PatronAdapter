using System.Globalization;

CultureInfo.CurrentCulture = CultureInfo.InvariantCulture;
try
{
    if (args.Length != 0 && args.Length != 2)
        throw new ArgumentException("Indica dos enteros.");
    int x = args.Length == 0 ? 5 : int.Parse(args[0]);
    int y = args.Length == 0 ? 6 : int.Parse(args[1]);
    Adaptador.Interfaz.ITarget directa = new Adaptador.Clases.Calcu();
    Adaptador.Interfaz.ITarget adaptada = new Adaptador.Clases.CAdaptador(new());
    int resultado = adaptada.Sumar(x, y);
    if (resultado != directa.Sumar(x, y))
        throw new InvalidOperationException("Los resultados no coinciden.");
    Console.WriteLine($"Suma directa y adaptada = {resultado}");
    return 0;
}
catch (Exception ex) when (ex is ArgumentException or FormatException or OverflowException or InvalidOperationException)
{
    Console.Error.WriteLine($"Entrada inválida. {ex.Message}");
    return 2;
}
