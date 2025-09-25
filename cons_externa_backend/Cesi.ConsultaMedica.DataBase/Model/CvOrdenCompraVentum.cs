using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Aqui se registran las orden de entrega y los documentos de entregas.
/// </summary>
public partial class CvOrdenCompraVentum
{
    public Guid Id { get; set; }

    public string? Codigo { get; set; }

    public DateTime FechaDoc { get; set; }

    public bool EsCompra { get; set; }

    /// <summary>
    /// Es quien entrega los productos o servicios.
    /// </summary>
    public Guid ProveedorId { get; set; }

    public string ProveedorDesc { get; set; } = null!;

    public Guid ReceptorId { get; set; }

    public string ReceptorDesc { get; set; } = null!;

    public Guid? CcajaIngresoEgresoId { get; set; }

    public Guid AlmacenId { get; set; }

    public Guid EstadoId { get; set; }

    /// <summary>
    /// Indica el origen del que viene:
    /// Para el caso de venta de laboratorio es el Id de la historia clínica que genera documento.
    /// </summary>
    public Guid? OrigenTipoId { get; set; }

    /// <summary>
    /// Para las ordenes de laboratorio, orden de imagen, orden de odontología.
    /// </summary>
    public Guid? OrigenId { get; set; }

    public string? Observaciones { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public Guid? AfiliadoId { get; set; }

    /// <summary>
    /// Empresa a la que esta afiliado el creador del documento.
    /// </summary>
    public Guid EmpresaPropietariaId { get; set; }

    public virtual AfilAfiliado? Afiliado { get; set; }

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalida { get; set; } = new List<AlmEntradaSalidum>();

    public virtual AlmAlmacen Almacen { get; set; } = null!;

    public virtual CcajaIngresoEgreso? CcajaIngresoEgreso { get; set; }

    public virtual ICollection<CcajaIngresoEgreso> CcajaIngresoEgresos { get; set; } = new List<CcajaIngresoEgreso>();

    public virtual ICollection<CvOrdenCompraVentaDet> CvOrdenCompraVentaDets { get; set; } = new List<CvOrdenCompraVentaDet>();

    public virtual ICollection<CvOrdenCompraVentaEtiquetum> CvOrdenCompraVentaEtiqueta { get; set; } = new List<CvOrdenCompraVentaEtiquetum>();

    public virtual PerPersonaJuridica EmpresaPropietaria { get; set; } = null!;

    public virtual SisClasificadorDet Estado { get; set; } = null!;

    public virtual SisClasificadorDet? OrigenTipo { get; set; }

    public virtual PerEntidad Proveedor { get; set; } = null!;

    public virtual PerEntidad Receptor { get; set; } = null!;
}
