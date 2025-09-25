using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class PerPersonaNatural
{
    public Guid Id { get; set; }

    public string? ApPaterno { get; set; }

    public string? ApMaterno { get; set; }

    public Guid EntidadId { get; set; }

    public Guid? LugarNacimientoId { get; set; }

    public string? LugarNacimientoDesc { get; set; }

    public string? DocIdentidad { get; set; }

    public string? DocIdentidadComp { get; set; }

    public Guid? DocIdentidadExpId { get; set; }

    public string? DocIdentidadExpDesc { get; set; }

    public Guid SexoId { get; set; }

    public string? SexoDesc { get; set; }

    public DateOnly? FechaNac { get; set; }

    /// <summary>
    /// Se registra la dirección particular
    /// </summary>
    public string? DirParticular { get; set; }

    /// <summary>
    /// Codigo historia clinica
    /// </summary>
    public string? HcCodigo { get; set; }

    public Guid? HcTipoSangreId { get; set; }

    public string? HcTipoSangreDesc { get; set; }

    /// <summary>
    /// Condición medica del paciente, que incluye: alergias, patologias de base, etc.
    /// </summary>
    public List<Guid>? MedCondicionMedica { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<AdmPersonaCargo> AdmPersonaCargos { get; set; } = new List<AdmPersonaCargo>();

    public virtual ICollection<AfilAfiliado> AfilAfiliados { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDets { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual ICollection<AgendaReserva> AgendaReservas { get; set; } = new List<AgendaReserva>();

    public virtual GenLugar? DocIdentidadExp { get; set; }

    public virtual PerEntidad Entidad { get; set; } = null!;

    public virtual SisClasificadorDet? HcTipoSangre { get; set; }

    public virtual GenLugar? LugarNacimiento { get; set; }

    public virtual ICollection<MedCondicionMedica> MedCondicionMedicas { get; set; } = new List<MedCondicionMedica>();

    public virtual ICollection<MedHistoriaClinica> MedHistoriaClinicas { get; set; } = new List<MedHistoriaClinica>();

    public virtual SisClasificadorDet Sexo { get; set; } = null!;

    public virtual ICollection<SisUsuario> SisUsuarios { get; set; } = new List<SisUsuario>();
}
