using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisUserClaim
{
    public Guid Id { get; set; }

    public Guid UserId { get; set; }

    public Guid EtiquetaId { get; set; }

    public string? EtiquetaDesc { get; set; }

    /// <summary>
    /// Indica a que grupo de etiqueta pertenece, el valor viene de ClasificadorDet
    /// </summary>
    public string EtiquetaTipoId { get; set; } = null!;

    public bool? Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenEtiquetum Etiqueta { get; set; } = null!;

    public virtual SisUsuario User { get; set; } = null!;
}
