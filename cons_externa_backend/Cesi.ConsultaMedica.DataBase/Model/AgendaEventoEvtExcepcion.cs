using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Se relacionan las agendas con las suspensiones que el usuario desee que tenga relación.
/// </summary>
public partial class AgendaEventoEvtExcepcion
{
    public Guid Id { get; set; }

    public bool Activo { get; set; }

    /// <summary>
    /// Alguna obervación de la modificación, por lo general el borrado.
    /// </summary>
    public string? Observaciones { get; set; }

    public Guid AgendaEventoId { get; set; }

    public Guid AgendaEventoExcepcionId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AgendaEvento AgendaEvento { get; set; } = null!;

    public virtual AgendaEventoExcepcion AgendaEventoExcepcion { get; set; } = null!;
}
