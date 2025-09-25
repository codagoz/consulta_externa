using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class CcajaIngresoEgresoPagoDet
{
    public Guid Id { get; set; }

    public Guid CcajaIngresoEgresoId { get; set; }

    public Guid TipoIngEgresoId { get; set; }

    public decimal? Monto { get; set; }

    public string? Observaciones { get; set; }

    public decimal? TipoCambioMonto { get; set; }

    public Guid TipoCambioId { get; set; }

    public virtual CcajaIngresoEgreso CcajaIngresoEgreso { get; set; } = null!;

    public virtual ICollection<CcajaIngresoEgresoDetImpuesto> CcajaIngresoEgresoDetImpuestos { get; set; } = new List<CcajaIngresoEgresoDetImpuesto>();

    public virtual SisClasificadorDet TipoIngEgreso { get; set; } = null!;
}
