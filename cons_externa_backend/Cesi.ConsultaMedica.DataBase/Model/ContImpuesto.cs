using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class ContImpuesto
{
    public Guid Id { get; set; }

    public Guid EmpresaId { get; set; }

    /// <summary>
    /// Inidica el orden en que se van a aplicar los impuestos en el caso que haya varios a aplicarse
    /// </summary>
    public int Orden { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripción { get; set; }

    /// <summary>
    /// Se usa en la venta, en la compra, en otros lugares, etc.
    /// </summary>
    public Guid TransaccionUsoId { get; set; }

    /// <summary>
    /// si su aplicacioń es por división, por porcentaje, monto fijo, etc.
    /// </summary>
    public Guid AplicacionTipoId { get; set; }

    public decimal Monto { get; set; }

    public bool Activo { get; set; }

    /// <summary>
    /// incida si el impuestos debe sumarte al total para mstarse al momento de imprimir la factura o si se suma y muestra por separado
    /// </summary>
    public bool? IncluidoPrecio { get; set; }

    /// <summary>
    /// Una vez calculado el impuesto se incluye en el monto base para el posterior calculo de otros impuestos
    /// </summary>
    public bool SeIncluyeEnMontoBase { get; set; }

    /// <summary>
    /// Indica si la base para el calculo de los impuetos es afectada por impuestos previos
    /// </summary>
    public bool EsBaseAfectada { get; set; }

    /// <summary>
    /// Es el monto real a facturar, sea en porcentaje o en monto fijo.
    /// </summary>
    public decimal? MontoReal { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual SisClasificadorDet AplicacionTipo { get; set; } = null!;

    public virtual ICollection<CcajaIngresoEgresoDetImpuesto> CcajaIngresoEgresoDetImpuestos { get; set; } = new List<CcajaIngresoEgresoDetImpuesto>();

    public virtual SisClasificadorDet TransaccionUso { get; set; } = null!;
}
