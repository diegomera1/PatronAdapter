namespace Adaptador.Clases;

// The legacy API only accepts an array. Its accumulator has a wider range.
public sealed class CalculadoraArray
{
    public long Suma(int[] operandos)
    {
        ArgumentNullException.ThrowIfNull(operandos);
        long suma = 0;
        foreach (int n in operandos) suma = checked(suma + n);
        return suma;
    }
}
