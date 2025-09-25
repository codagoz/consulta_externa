using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedEvolucionClinicaEtiquetum
{
    public Guid Id { get; set; }

    public Guid EtiquetaId { get; set; }

    public string? EtiquetaDesc { get; set; }

    public Guid MedEvolucionClinicaId { get; set; }

    public bool? Activo { get; set; }

    public string? Observaciones { get; set; }

    public Guid CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public int? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenEtiquetum Etiqueta { get; set; } = null!;

    public virtual MedHistoriaClinica MedEvolucionClinica { get; set; } = null!;
}
