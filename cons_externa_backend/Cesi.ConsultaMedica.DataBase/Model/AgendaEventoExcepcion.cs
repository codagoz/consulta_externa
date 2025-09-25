using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Aqui se registran todos las suspensiones, las fichas que esten en medio de la fecha_hora_inicio y la fecha_hora_fin no deben estar disponibles para entrega
/// </summary>
public partial class AgendaEventoExcepcion
{
    public Guid Id { get; set; }

    public string Motivo { get; set; } = null!;

    public DateTime FechaHoraInicio { get; set; }

    public DateTime FechaHoraFin { get; set; }

    public bool Activo { get; set; }

    /// <summary>
    /// indica que esta suspensión se ejecuta en la misma fecha todos los años.
    /// </summary>
    public bool EsIndefinido { get; set; }

    public Guid CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AgendaEventoEvtExcepcion> AgendaEventoEvtExcepcions { get; set; } = new List<AgendaEventoEvtExcepcion>();
}
