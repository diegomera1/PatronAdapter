using Adaptador.Interfaz;

namespace Adaptador.Clases;

public sealed class CAdaptador(CalculadoraArray origen) : ITarget
{
    public int Sumar(int a, int b) => checked((int)origen.Suma([a, b]));
}
