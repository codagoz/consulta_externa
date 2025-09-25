using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// aqui se registra la ficha, la reserva de atención en una agenda de un médico, de afilaiciones, etc
/// </summary>
public partial class AgendaReserva
{
    public Guid Id { get; set; }

    /// <summary>
    /// El turno nro cero es turno de emergencia, que sale fuera de la espera.
    /// </summary>
    public int NroTurno { get; set; }

    public Guid ReservadorId { get; set; }

    public string ReservadorDesc { get; set; } = null!;

    public DateTime FechaReserva { get; set; }

    public bool Borrado { get; set; }

    public string? Observacion { get; set; }

    /// <summary>
    /// Aqui se registran datos de la reserva, como codigo titular de reserva, para el caso que sea el tutular del grupo familiar deberá registrarse el mismo ID del titular.
    /// titular_id
    /// </summary>
    public string? DatosReserva { get; set; }

    public Guid AgendaEventoId { get; set; }

    /// <summary>
    /// De donde viene el registro de ficha, si es de fichaje, si viene de consulta medica, si viene de afiliación
    /// </summary>
    public Guid OrigenTipoId { get; set; }

    /// <summary>
    /// El ID de identificador del origen, si fuera necesario, en el caso de las reservas de fichaje estas no tiene un origen de
    /// </summary>
    public Guid? OrigenId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AgendaEvento AgendaEvento { get; set; } = null!;

    public virtual SisUsuario Creador { get; set; } = null!;

    public virtual PerPersonaNatural Reservador { get; set; } = null!;
}
