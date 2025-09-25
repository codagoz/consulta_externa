using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class CvOrdenCompraVentaDet
{
    public Guid Id { get; set; }

    /// <summary>
    /// Aqui se registran todos los productos y servicios que pueden agrupar a los registros realizados en la entradas a almacen.
    /// </summary>
    public Guid ProductoServicioId { get; set; }

    public string? ProductoServicioDesc { get; set; }

    public string? ProductoServicioCodigo { get; set; }

    /// <summary>
    /// El precio de ventan cuando se trata de una compra es registrar el precio al que se estima vender el producto o servicio que se esta introducciendo a la BD
    /// </summary>
    public decimal? PrecioVenta { get; set; }

    /// <summary>
    /// Es el precio al cual se compra o vende un servicio, el precio de venta.
    /// </summary>
    public decimal PrecioCompraVenta { get; set; }

    public string? Observaciones { get; set; }

    public Guid CvOrdenCompraVentaId { get; set; }

    /// <summary>
    /// Este campo indica que tipo de dato es este detalle de producto, una anotación, separador, etc.
    /// </summary>
    public Guid TipoDetalleId { get; set; }

    public bool? Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual CvOrdenCompraVentum CvOrdenCompraVenta { get; set; } = null!;

    public virtual ICollection<MedHistoriaClinica> MedHistoriaClinicas { get; set; } = new List<MedHistoriaClinica>();

    public virtual AlmProductoServicio ProductoServicio { get; set; } = null!;

    public virtual SisClasificadorDet TipoDetalle { get; set; } = null!;
}
