using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Tabla para guardar todas las etiquetas.
/// </summary>
public partial class GenEtiquetum
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    /// <summary>
    /// Indica que entidad es la que es propietaria de la tabla.
    /// </summary>
    public Guid OrigenTipoId { get; set; }

    public bool? Activo { get; set; }

    public Guid? PadreId { get; set; }

    public List<Guid>? PadrePath { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public int? AssiId { get; set; }

    public int? AssiDbId { get; set; }

    public virtual ICollection<AdmCargoEtiquetum> AdmCargoEtiqueta { get; set; } = new List<AdmCargoEtiquetum>();

    public virtual ICollection<AfilSeguroTipoEtiquetum> AfilSeguroTipoEtiqueta { get; set; } = new List<AfilSeguroTipoEtiquetum>();

    public virtual ICollection<AgendaEventoEtiquetum> AgendaEventoEtiqueta { get; set; } = new List<AgendaEventoEtiquetum>();

    public virtual ICollection<AlmAlmacenEtiquetum> AlmAlmacenEtiqueta { get; set; } = new List<AlmAlmacenEtiquetum>();

    public virtual ICollection<AlmProductoServicioEtiquetum> AlmProductoServicioEtiqueta { get; set; } = new List<AlmProductoServicioEtiquetum>();

    public virtual ICollection<CvOrdenCompraVentaEtiquetum> CvOrdenCompraVentaEtiqueta { get; set; } = new List<CvOrdenCompraVentaEtiquetum>();

    public virtual ICollection<GenEtiquetum> InversePadre { get; set; } = new List<GenEtiquetum>();

    public virtual ICollection<MedCondicionMedica> MedCondicionMedicas { get; set; } = new List<MedCondicionMedica>();

    public virtual ICollection<MedEvolucionClinicaEtiquetum> MedEvolucionClinicaEtiqueta { get; set; } = new List<MedEvolucionClinicaEtiquetum>();

    public virtual SisClasificadorDet OrigenTipo { get; set; } = null!;

    public virtual GenEtiquetum? Padre { get; set; }

    public virtual ICollection<PerEntidadEtiquetum> PerEntidadEtiqueta { get; set; } = new List<PerEntidadEtiquetum>();

    public virtual ICollection<SisRolClaim> SisRolClaims { get; set; } = new List<SisRolClaim>();

    public virtual ICollection<SisUserClaim> SisUserClaims { get; set; } = new List<SisUserClaim>();
}
