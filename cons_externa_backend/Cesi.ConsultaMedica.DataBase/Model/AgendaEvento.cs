using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Se guardan los eventos, estos eventos pueden ser programación de atanción en consultorio, atención por parte de un servicio, eso significa que no tienen un propietario en sí sino un grupo de personas propietarias, en este cato con las etiquetas se indica el origen. para el caso de servicios se etiquetaria como una agenda de evento de servicio.
/// </summary>
public partial class AgendaEvento
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    /// <summary>
    /// Si el calendario es personal, laboral, o de sistema
    /// </summary>
    public Guid TipoAgendaId { get; set; }

    public Guid TipoOrigenId { get; set; }

    public Guid? OrigenId { get; set; }

    /// <summary>
    /// Tiene una relación con etiqueta que indica la visibilidad que tiene el evento de al agenda. Si es visible sólo para mi, para la institución, para todos. etc
    /// </summary>
    public List<Guid>? Etiquetas { get; set; }

    /// <summary>
    /// fecha en la que las agendas comienzan a estar activas. Las horas de estas fechas, son las que sirven de inicio para todos los dias seleccionado.
    /// </summary>
    public DateTime FechaHoraInicio { get; set; }

    /// <summary>
    /// El tiempo que tomara la actividad en minutos
    /// </summary>
    public int TiempoEvento { get; set; }

    public DateTime? FechaHoraFin { get; set; }

    public long TodoElDia { get; set; }

    /// <summary>
    /// Se repite cada dias, semanas, meses o años.
    /// cuando se indica que se repite cada semana se indica los dias de la semana que se repite
    /// </summary>
    public Guid RepetirId { get; set; }

    /// <summary>
    /// Numero del intervalo en segundos, mnutos, horas, dias, semanas o años que se va a repetir el evento
    /// </summary>
    public int RepetirCada { get; set; }

    /// <summary>
    /// Número de ocurrencias del evento
    /// </summary>
    public int? FinalizaOcurrencias { get; set; }

    /// <summary>
    /// Fecha en la que se deja de usar esta agenda
    /// </summary>
    public DateTime? FinalizaFecha { get; set; }

    public bool? Dom { get; set; }

    public bool? Lun { get; set; }

    public bool? Mar { get; set; }

    public bool? Mier { get; set; }

    public bool? Jue { get; set; }

    public bool? Vie { get; set; }

    public bool? Sab { get; set; }

    /// <summary>
    /// Tipo de alarma que va a tner el evento: email, notificación de sistema, sms, etc.
    /// </summary>
    public Guid AlarmaId { get; set; }

    public string? Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AgendaEventoEtiquetum> AgendaEventoEtiqueta { get; set; } = new List<AgendaEventoEtiquetum>();

    public virtual ICollection<AgendaEventoEvtExcepcion> AgendaEventoEvtExcepcions { get; set; } = new List<AgendaEventoEvtExcepcion>();

    public virtual ICollection<AgendaReserva> AgendaReservas { get; set; } = new List<AgendaReserva>();

    public virtual SisClasificadorDet Alarma { get; set; } = null!;

    public virtual SisClasificadorDet Repetir { get; set; } = null!;

    public virtual SisClasificadorDet TipoAgenda { get; set; } = null!;

    public virtual SisClasificadorDet TipoOrigen { get; set; } = null!;
}
