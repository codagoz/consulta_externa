using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Aqui se registran todas los datos que se generan en la consulta médica, en informe de trabajo social, etc, se esta realizada en el consultorio o en internacion.
/// Todos los registros se discriminan por el campo tipo_registro_id
/// Consulta médica
/// Receta médica,
/// Laboratorio,
/// Baja médica,
/// Compra de servicios(Derivaciones),
/// Informe de laboratorio
/// Informe de imagenologia
/// Informe de radiologia
/// Informe de electrocardiograma
/// </summary>
public partial class MedHistoriaClinica
{
    public Guid Id { get; set; }

    /// <summary>
    /// Tipo de registro en la historia clinica, si es consulta externa, atencion en UTI,  visita hospitalaria, transcripcion, consulta en internacion, etc
    /// </summary>
    public Guid TipoRegistroId { get; set; }

    public string? TipoRegistroDesc { get; set; }

    public string? Codigo { get; set; }

    /// <summary>
    /// Se guardan los signos vitales, bajas médicas, etc.
    /// SIGNOS_VITALES
    /// fecha_toma
    /// edad_texto
    /// edad_anio
    /// edad_meses
    /// edad_dias
    /// talla
    /// peso
    /// temperatura
    /// fum
    /// pres_art_sistolica
    /// pres_art_diastolica
    /// frecuencia_cardiaca
    /// BAJA_MEDICA
    /// minutos_baja
    /// tipo_baja_id
    /// fecha_inicio
    /// fecha_fin
    /// fecha_retorno-&gt;retorno al trabajo
    /// lugar_reposo
    /// </summary>
    public string DatosEvolucion { get; set; } = null!;

    public DateTime FechaDoc { get; set; }

    public List<Guid>? DiagnosticoCie { get; set; }

    public Guid PacienteId { get; set; }

    public string? PacienteDesc { get; set; }

    public Guid? PadreId { get; set; }

    public List<Guid>? PadrePath { get; set; }

    public List<Guid>? ArchivoAdjuntos { get; set; }

    /// <summary>
    /// deveria ser orden de venta salida
    /// </summary>
    public Guid? CvCompraVentaDetId { get; set; }

    public Guid? MedicoId { get; set; }

    public string? MedicoDesc { get; set; }

    /// <summary>
    /// el creador es el que genera la orden
    /// </summary>
    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    /// <summary>
    /// la fecha en la que se crea la orden
    /// </summary>
    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    /// <summary>
    /// La matricula con la que el afiliado ha sido atendido
    /// </summary>
    public Guid? AfiliadoId { get; set; }

    public int? AssiId { get; set; }

    public virtual AfilAfiliado? Afiliado { get; set; }

    public virtual CvOrdenCompraVentaDet? CvCompraVentaDet { get; set; }

    public virtual ICollection<MedHistoriaClinica> InversePadre { get; set; } = new List<MedHistoriaClinica>();

    public virtual ICollection<MedEvolucionClinicaDignosticoCie> MedEvolucionClinicaDignosticoCies { get; set; } = new List<MedEvolucionClinicaDignosticoCie>();

    public virtual ICollection<MedEvolucionClinicaEtiquetum> MedEvolucionClinicaEtiqueta { get; set; } = new List<MedEvolucionClinicaEtiquetum>();

    public virtual ICollection<MedLaboInformeEstudioDet> MedLaboInformeEstudioDets { get; set; } = new List<MedLaboInformeEstudioDet>();

    public virtual PerPersonaNatural Paciente { get; set; } = null!;

    public virtual MedHistoriaClinica? Padre { get; set; }

    public virtual SisClasificadorDet TipoRegistro { get; set; } = null!;

    public virtual ICollection<ArchivoCache> Archivos { get; set; } = new List<ArchivoCache>();
}
