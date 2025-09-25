using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Registra los impuestos relacionados con cada uno de las lineas/detalles de lo que se ha registrado para las ventas.
/// </summary>
public partial class CcajaIngresoEgresoDetImpuesto
{
    public Guid Id { get; set; }

    public Guid CcajaIngresoEgresoDetId { get; set; }

    public Guid ContImpuestosId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual CcajaIngresoEgresoPagoDet CcajaIngresoEgresoDet { get; set; } = null!;

    public virtual ContImpuesto ContImpuestos { get; set; } = null!;
}
