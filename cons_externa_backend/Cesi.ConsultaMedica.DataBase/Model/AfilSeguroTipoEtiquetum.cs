using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Tabla donde se asocian todas las etiquetas de tipo de sistemas
/// </summary>
public partial class AfilSeguroTipoEtiquetum
{
    public Guid Id { get; set; }

    public Guid SeguroTipoId { get; set; }

    public Guid EtiquetaId { get; set; }

    public string? EtiquetaDesc { get; set; }

    /// <summary>
    /// Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet
    /// </summary>
    public Guid? EtiquetaTipoId { get; set; }

    public bool? Activo { get; set; }

    public string? Observaciones { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenEtiquetum Etiqueta { get; set; } = null!;

    public virtual AfilSeguroTipo SeguroTipo { get; set; } = null!;
}
