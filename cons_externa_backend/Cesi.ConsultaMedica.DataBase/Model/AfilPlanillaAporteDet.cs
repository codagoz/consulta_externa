using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AfilPlanillaAporteDet
{
    public Guid Id { get; set; }

    public decimal Salario { get; set; }

    public decimal? Aporte { get; set; }

    public int NroDocumento { get; set; }

    public string? NroDocComplemento { get; set; }

    public DateOnly? FechaNacimiento { get; set; }

    public string Nombres { get; set; } = null!;

    public string? ApPaterno { get; set; }

    public string? ApMaterno { get; set; }

    public Guid? EmpleadoId { get; set; }

    public Guid PlanillaAporteId { get; set; }

    public bool Procesado { get; set; }

    public string? Observaciones { get; set; }

    public Guid? SexoId { get; set; }

    /// <summary>
    /// Si es tiempo completo, tiempo horario, tiempo parcial, tele-trabajo, etc.
    /// </summary>
    public Guid JornadaLaboralId { get; set; }

    public Guid? ResidenciaId { get; set; }

    public Guid EstadoId { get; set; }

    /// <summary>
    /// Otros datos que se adicionan a la planilla
    /// {
    /// &quot;carrera_desc&quot;:&quot;INGENIERIA INSDUSTRIAL&quot;
    /// }
    /// </summary>
    public string? Datos { get; set; }

    public virtual PerPersonaNatural? Empleado { get; set; }

    public virtual SisClasificadorDet Estado { get; set; } = null!;

    public virtual SisClasificadorDet JornadaLaboral { get; set; } = null!;

    public virtual AfilPlanillaAporte PlanillaAporte { get; set; } = null!;

    public virtual GenLugar? Residencia { get; set; }

    public virtual SisClasificadorDet? Sexo { get; set; }
}
