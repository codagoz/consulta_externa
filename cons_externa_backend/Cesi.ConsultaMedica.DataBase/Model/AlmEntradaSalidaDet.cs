using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AlmEntradaSalidaDet
{
    public Guid Id { get; set; }

    public Guid ProductoServicioId { get; set; }

    public string? ProductoServicioCodigo { get; set; }

    public string? ProductoServicioDesc { get; set; }

    public DateOnly? FechaVenc { get; set; }

    public string? Lote { get; set; }

    public decimal? Cantidad { get; set; }

    public decimal PrecioEntSalida { get; set; }

    public decimal? PrecioVenta { get; set; }

    public string? Observaciones { get; set; }

    public Guid AlmEntradaSalidaId { get; set; }

    public Guid? OrigenEntSalId { get; set; }

    /// <summary>
    /// Indica si es un detalle de producto, si es una anotación o separador
    /// </summary>
    public Guid TipoDetalleId { get; set; }

    public bool Borrado { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AlmEntradaSalidum AlmEntradaSalida { get; set; } = null!;

    public virtual ICollection<AlmEntradaSalidaDet> InverseOrigenEntSal { get; set; } = new List<AlmEntradaSalidaDet>();

    public virtual ICollection<MedLaboInformeEstudioDet> MedLaboInformeEstudioDets { get; set; } = new List<MedLaboInformeEstudioDet>();

    public virtual AlmEntradaSalidaDet? OrigenEntSal { get; set; }

    public virtual AlmProductoServicio ProductoServicio { get; set; } = null!;

    public virtual SisClasificadorDet TipoDetalle { get; set; } = null!;
}
