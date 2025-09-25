using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AfilPlanillaAporte
{
    public Guid Id { get; set; }

    public int Mes { get; set; }

    public int Anio { get; set; }

    /// <summary>
    /// Indica si la planilla ha sido procesada para aumentar o dejar sin cambios el estado de la cobertura del afiliado o asegurado
    /// </summary>
    public bool? Procesado { get; set; }

    public decimal SalarioMinimoNal { get; set; }

    public Guid TipoSeguroId { get; set; }

    public bool Borrado { get; set; }

    /// <summary>
    /// Es el porcentaje que se aporta a la seguridad social
    /// </summary>
    public decimal PtjeAporteSeguridadSocial { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDets { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual AfilSeguroTipo TipoSeguro { get; set; } = null!;
}
