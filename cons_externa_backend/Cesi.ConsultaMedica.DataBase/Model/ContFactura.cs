using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class ContFactura
{
    public Guid Id { get; set; }

    public DateTime? Nit { get; set; }

    public int Numero { get; set; }

    public bool Autorizacion { get; set; }

    public DateTime? FechaFactura { get; set; }

    public List<long> CodigoCompraVenta { get; set; } = null!;

    public Guid ProveedorId { get; set; }

    public bool EsCompra { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<CcajaIngresoEgreso> CcajaIngresoEgresos { get; set; } = new List<CcajaIngresoEgreso>();

    public virtual PerEntidad Proveedor { get; set; } = null!;
}
