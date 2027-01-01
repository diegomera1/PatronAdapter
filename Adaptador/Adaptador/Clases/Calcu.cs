using Adaptador.Interfaz;

namespace Adaptador.Clases;

public sealed class Calcu : ITarget
{
    public int Sumar(int a, int b) => checked(a + b);
}
