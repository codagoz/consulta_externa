using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumentoDet
{
    public Guid Id { get; set; }

    public string Valor { get; set; } = null!;

    public Guid DocDocumentoId { get; set; }

    public Guid TipoDatoId { get; set; }

    public virtual DocDocumento DocDocumento { get; set; } = null!;

    public virtual SisClasificadorDet TipoDato { get; set; } = null!;
}
