using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedEvolucionClinicaDignosticoCie
{
    public Guid Id { get; set; }

    public Guid MedEvolucionClinicaId { get; set; }

    public Guid MedDiagnosticoCieId { get; set; }

    public string MedDiagnosticoCieDesc { get; set; } = null!;

    public bool Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual MedDiagnosticoCie MedDiagnosticoCie { get; set; } = null!;

    public virtual MedHistoriaClinica MedEvolucionClinica { get; set; } = null!;
}
