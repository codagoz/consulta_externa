using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumentoDetPlantilla
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public Guid TipoDatoId { get; set; }

    public Guid DocFormularioPlantillaId { get; set; }

    public virtual DocDocumentoPlantilla DocFormularioPlantilla { get; set; } = null!;

    public virtual SisClasificadorDet TipoDato { get; set; } = null!;
}
