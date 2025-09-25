using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Plan presupeustario y Plan Unico de cuenta, se determina por el tipo_id
/// </summary>
public partial class ContPlanCuenta
{
    public Guid Id { get; set; }

    public string CodigoCuenta { get; set; } = null!;

    public string NombreCuenta { get; set; } = null!;

    public string? Descripcion { get; set; }

    public Guid? CuentaPadreId { get; set; }

    /// <summary>
    /// si es cuenta debe o haber, ingreso o salida
    /// </summary>
    public bool EsDebe { get; set; }

    /// <summary>
    /// Si es plan de cuentas contable o clasificador presupuestario
    /// </summary>
    public Guid TipoId { get; set; }

    public virtual ContPlanCuenta? CuentaPadre { get; set; }

    public virtual ICollection<ContPlanCuenta> InverseCuentaPadre { get; set; } = new List<ContPlanCuenta>();

    public virtual SisClasificadorDet Tipo { get; set; } = null!;
}
