using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumentoEtiquetum
{
    public Guid Id { get; set; }

    public string Name { get; set; } = null!;

    public string? Descripcion { get; set; }

    public bool? Activo { get; set; }

    public Guid CargoId { get; set; }

    public Guid TipoDocumentoId { get; set; }

    public virtual AdmCargo Cargo { get; set; } = null!;

    public virtual SisClasificadorDet TipoDocumento { get; set; } = null!;
}
