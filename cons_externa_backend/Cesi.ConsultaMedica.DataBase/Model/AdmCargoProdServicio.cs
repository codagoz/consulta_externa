using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Se almacena todos los servicios que presta un cargo dentro de la institución
/// </summary>
public partial class AdmCargoProdServicio
{
    public Guid Id { get; set; }

    public Guid AdmCargoId { get; set; }

    public Guid AlmProductoServicioId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AdmCargo AdmCargo { get; set; } = null!;

    public virtual AlmProductoServicio AlmProductoServicio { get; set; } = null!;
}
