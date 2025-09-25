using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class PerPersonaJuridica
{
    public Guid Id { get; set; }

    /// <summary>
    /// Es el código que le asigna la OBT como codigo de empleador
    /// </summary>
    public string? CodigoEmpleador { get; set; }

    public string? CodigoEnteGestor { get; set; }

    public Guid EntidadId { get; set; }

    /// <summary>
    /// Clasifica el tipo de persona juridica: ente gestor, empleador, otros.....
    /// </summary>
    public Guid? TipoId { get; set; }

    /// <summary>
    /// este dato contiene la configuración para las entidades de tipo empresas, por ejemplo los ssu, en esta columna se guardan datos como conexión a servidores.
    /// </summary>
    public string? ConfigData { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<AdmCargo> AdmCargos { get; set; } = new List<AdmCargo>();

    public virtual ICollection<AdmSucursal> AdmSucursals { get; set; } = new List<AdmSucursal>();

    public virtual ICollection<AfilAfiliadoAutorizacion> AfilAfiliadoAutorizacions { get; set; } = new List<AfilAfiliadoAutorizacion>();

    public virtual ICollection<AfilSeguroTipo> AfilSeguroTipos { get; set; } = new List<AfilSeguroTipo>();

    public virtual ICollection<AlmAlmacen> AlmAlmacens { get; set; } = new List<AlmAlmacen>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalida { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<AlmHojaProdServicio> AlmHojaProdServicios { get; set; } = new List<AlmHojaProdServicio>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVenta { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual PerEntidad Entidad { get; set; } = null!;

    public virtual ICollection<SisUsuario> SisUsuarios { get; set; } = new List<SisUsuario>();

    public virtual SisClasificadorDet? Tipo { get; set; }
}
