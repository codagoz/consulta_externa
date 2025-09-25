using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Todos los servicios médicos se registran como venta de servicio, tambien todos los servicios que se compran a proveedor externos se registran, pero al final se decide si cobrar o no el servicio.
/// </summary>
public partial class CcajaIngresoEgreso
{
    public Guid Id { get; set; }

    public string? CodigoCv { get; set; }

    /// <summary>
    /// es ingreso-&gt; true
    /// es egreso -&gt; false
    /// </summary>
    public bool EsIngreso { get; set; }

    public DateTime FechaDoc { get; set; }

    /// <summary>
    /// primero en el clasificador se registra de que araea es:
    /// Medicina
    ///      Farmacia
    ///      Laboratorio
    ///      Odontologia
    /// Administiva
    ///     Material de escritorio
    ///     Material de limpieza.
    /// </summary>
    public Guid TipoId { get; set; }

    public Guid PersonaRecibeEntregaId { get; set; }

    public Guid ProveedorId { get; set; }

    public Guid? FacturaId { get; set; }

    /// <summary>
    /// Se relaciona con algún servicio que se haya prestado en salud. 
    /// Todos los servicios médicos se registran como venta de servicio, pero al final se decide si cobrar o no el servicio.
    /// </summary>
    public Guid? CvOrdenCompraVentaId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<CcajaIngresoEgresoPagoDet> CcajaIngresoEgresoPagoDets { get; set; } = new List<CcajaIngresoEgresoPagoDet>();

    public virtual CvOrdenCompraVentum? CvOrdenCompraVenta { get; set; }

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVentaNavigation { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual ContFactura? Factura { get; set; }

    public virtual PerEntidad PersonaRecibeEntrega { get; set; } = null!;

    public virtual PerEntidad Proveedor { get; set; } = null!;

    public virtual SisClasificadorDet Tipo { get; set; } = null!;
}
