using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AdmPersonaCargo
{
    public Guid Id { get; set; }

    public Guid CargoId { get; set; }

    public Guid PersonaNaturalId { get; set; }

    /// <summary>
    /// Fecha de inicio de la persona en el cargo que se le ha asignado
    /// </summary>
    public DateTime? FechaIni { get; set; }

    public DateTime? FechaFin { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AdmCargo Cargo { get; set; } = null!;

    public virtual PerPersonaNatural PersonaNatural { get; set; } = null!;
}
