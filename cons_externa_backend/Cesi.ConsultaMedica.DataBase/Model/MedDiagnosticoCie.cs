using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedDiagnosticoCie
{
    public Guid Id { get; set; }

    public string Codigo { get; set; } = null!;

    public string? Descipcion { get; set; }

    public Guid? PadreId { get; set; }

    public List<Guid>? Path { get; set; }

    public Guid GrupoCieId { get; set; }

    public string? GrupoCieDesc { get; set; }

    public virtual SisClasificadorDet GrupoCie { get; set; } = null!;

    public virtual ICollection<MedEvolucionClinicaDignosticoCie> MedEvolucionClinicaDignosticoCies { get; set; } = new List<MedEvolucionClinicaDignosticoCie>();

    public virtual ICollection<ProdProductoServicioDiagnosticoCie> ProdProductoServicioDiagnosticoCies { get; set; } = new List<ProdProductoServicioDiagnosticoCie>();
}
