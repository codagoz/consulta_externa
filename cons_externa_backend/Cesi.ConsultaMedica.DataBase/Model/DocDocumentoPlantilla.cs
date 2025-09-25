using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumentoPlantilla
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public Guid TipoDocumentoId { get; set; }

    public virtual ICollection<DocDocumentoDetPlantilla> DocDocumentoDetPlantillas { get; set; } = new List<DocDocumentoDetPlantilla>();

    public virtual ICollection<DocDocumento> DocDocumentos { get; set; } = new List<DocDocumento>();

    public virtual SisClasificadorDet TipoDocumento { get; set; } = null!;
}
