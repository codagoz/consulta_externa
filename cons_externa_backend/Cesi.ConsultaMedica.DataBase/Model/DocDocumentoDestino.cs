using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumentoDestino
{
    public Guid Id { get; set; }

    public Guid DocumentoId { get; set; }

    public Guid CargoId { get; set; }

    public string? Observaciones { get; set; }

    public DateTime? FechaVista { get; set; }

    public virtual AdmCargo Cargo { get; set; } = null!;

    public virtual DocDocumento Documento { get; set; } = null!;
}
