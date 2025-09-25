using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AgendaEventoEtiquetum
{
    public Guid Id { get; set; }

    public Guid EventoId { get; set; }

    public Guid EtiquetaId { get; set; }

    public string? EtiquetaDesc { get; set; }

    /// <summary>
    /// Valor de la etiqueta.
    /// </summary>
    public decimal EtiquetaValor { get; set; }

    public string? Observaciones { get; set; }

    public bool? Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenEtiquetum Etiqueta { get; set; } = null!;

    public virtual AgendaEvento Evento { get; set; } = null!;
}
