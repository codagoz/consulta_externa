using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class ProdProductoServicioDiagnosticoCie
{
    public Guid Id { get; set; }

    public Guid ProdProductoServId { get; set; }

    public Guid MedDiagnosticoCieId { get; set; }

    public virtual MedDiagnosticoCie MedDiagnosticoCie { get; set; } = null!;

    public virtual AlmProductoServicio ProdProductoServ { get; set; } = null!;
}
