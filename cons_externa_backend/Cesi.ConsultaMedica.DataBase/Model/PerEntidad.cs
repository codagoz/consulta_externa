using System;
using System.Collections.Generic;
using HotChocolate;
using NpgsqlTypes;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// en el caso de la persona es la suma de nombre ap am.
/// </summary>
public partial class PerEntidad
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    public string? TelfCelular { get; set; }

    public string? TelfFijo { get; set; }

    public string? Nit { get; set; }

    /// <summary>
    /// Se registra la dirección de trabajo
    /// </summary>
    public string? DirTrabajo { get; set; }

    /// <summary>
    /// se registra la dirección particular
    /// </summary>
    public string? DirPersonal { get; set; }

    public bool EsPersonaNatural { get; set; }

    public string? CuentaBanco { get; set; }

    public string? Email { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }
    [GraphQLIgnore]
    public NpgsqlTsVector? SearchVector { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<AfilSeguroTipo> AfilSeguroTipos { get; set; } = new List<AfilSeguroTipo>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalidumProveedors { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalidumReceptors { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<AlmHojaProdServicio> AlmHojaProdServicios { get; set; } = new List<AlmHojaProdServicio>();

    public virtual ICollection<CcajaIngresoEgreso> CcajaIngresoEgresoPersonaRecibeEntregas { get; set; } = new List<CcajaIngresoEgreso>();

    public virtual ICollection<CcajaIngresoEgreso> CcajaIngresoEgresoProveedors { get; set; } = new List<CcajaIngresoEgreso>();

    public virtual ICollection<ContFactura> ContFacturas { get; set; } = new List<ContFactura>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVentumProveedors { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVentumReceptors { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual ICollection<PerEntidadEtiquetum> PerEntidadEtiqueta { get; set; } = new List<PerEntidadEtiquetum>();

    public virtual ICollection<PerPersonaJuridica> PerPersonaJuridicas { get; set; } = new List<PerPersonaJuridica>();

    public virtual ICollection<PerPersonaNatural> PerPersonaNaturals { get; set; } = new List<PerPersonaNatural>();
}
