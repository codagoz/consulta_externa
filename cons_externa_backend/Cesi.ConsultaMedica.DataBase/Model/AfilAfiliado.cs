using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AfilAfiliado
{
    public Guid Id { get; set; }

    public string? CodigoMatricula { get; set; }

    public DateTime FechaAfiliacion { get; set; }

    /// <summary>
    /// Fecha en la que se termina la vigencia del carnet de asegurado.
    /// </summary>
    public DateTime? FechaFinVigencia { get; set; }

    /// <summary>
    /// Es la fecha de Finalizacion de atención del asegurado, debe contener Fecha, esta fecha es actualizada según la planilla de aporte que presente el empleador.
    /// </summary>
    public DateTime? FechaFinAtencion { get; set; }

    /// <summary>
    /// es la fecha_fin_atencion más el periodo de cobertura que dispone la ley
    /// </summary>
    public DateTime? FechaFinAtencionCesantia { get; set; }

    public Guid PersonaId { get; set; }

    /// <summary>
    /// Lugar en donde vive el asegurado
    /// </summary>
    public Guid ResidenciaId { get; set; }

    /// <summary>
    /// cuando unicamente el afiliado es beneficiario tiene un titular en esta columna
    /// </summary>
    public Guid? TitularId { get; set; }

    public Guid ParentestoId { get; set; }

    /// <summary>
    /// Indica si esta pre-afiliado, afiliado,
    /// </summary>
    public Guid EstadoId { get; set; }

    public string EstadoObservacion { get; set; } = null!;

    public Guid BdpaEstadoId { get; set; }

    public string? BdpaEstadoDesc { get; set; }

    public DateTime? BdpaEstadoFechaReg { get; set; }

    /// <summary>
    /// Aqui se registran todas las etiquetas que se le pueden dar a un afiliado.
    /// Cargo: Administrador, portero, docente, etc
    /// Sección de trabajo: Docente, Administrativo, Estudiante SUE
    /// </summary>
    public List<Guid>? Etiquetas { get; set; }

    public Guid SeguroTipoId { get; set; }

    public string? Observaciones { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AfilAfiliadoArchivo> AfilAfiliadoArchivos { get; set; } = new List<AfilAfiliadoArchivo>();

    public virtual ICollection<AfilAfiliadoAutorizacion> AfilAfiliadoAutorizacions { get; set; } = new List<AfilAfiliadoAutorizacion>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalida { get; set; } = new List<AlmEntradaSalidum>();

    public virtual SisClasificadorDet BdpaEstado { get; set; } = null!;

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVenta { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual SisClasificadorDet Estado { get; set; } = null!;

    public virtual ICollection<AfilAfiliado> InverseTitular { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<MedHistoriaClinica> MedHistoriaClinicas { get; set; } = new List<MedHistoriaClinica>();

    public virtual SisClasificadorDet Parentesto { get; set; } = null!;

    public virtual PerPersonaNatural Persona { get; set; } = null!;

    public virtual GenLugar Residencia { get; set; } = null!;

    public virtual AfilSeguroTipo SeguroTipo { get; set; } = null!;

    public virtual AfilAfiliado? Titular { get; set; }
}
