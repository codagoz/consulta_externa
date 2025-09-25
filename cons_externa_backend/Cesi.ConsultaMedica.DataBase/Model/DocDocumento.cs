using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class DocDocumento
{
    public Guid Id { get; set; }

    public string? Codigo { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    public Guid TipoDocumentoId { get; set; }

    public Guid DocDocumentoPlantillaId { get; set; }

    public List<Guid>? CodigosDetalles { get; set; }

    public bool Archivado { get; set; }

    public List<Guid>? Etiquetas { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual SisUsuario Creador { get; set; } = null!;

    public virtual ICollection<DocDocumentoDestino> DocDocumentoDestinos { get; set; } = new List<DocDocumentoDestino>();

    public virtual ICollection<DocDocumentoDet> DocDocumentoDets { get; set; } = new List<DocDocumentoDet>();

    public virtual DocDocumentoPlantilla DocDocumentoPlantilla { get; set; } = null!;

    public virtual SisClasificadorDet TipoDocumento { get; set; } = null!;
}
