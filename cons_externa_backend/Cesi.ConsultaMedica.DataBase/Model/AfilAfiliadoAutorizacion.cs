using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AfilAfiliadoAutorizacion
{
    public Guid Id { get; set; }

    public string Codigo { get; set; } = null!;

    public DateTime FechaInicio { get; set; }

    public DateTime FechaFin { get; set; }

    public Guid? RegistradorId { get; set; }

    public string? RegistradorDesc { get; set; }

    public DateTime? RegistradorFecha { get; set; }

    public Guid AfilMatriculaId { get; set; }

    public Guid EnteGestorDestId { get; set; }

    public virtual AfilAfiliado AfilMatricula { get; set; } = null!;

    public virtual PerPersonaJuridica EnteGestorDest { get; set; } = null!;
}
