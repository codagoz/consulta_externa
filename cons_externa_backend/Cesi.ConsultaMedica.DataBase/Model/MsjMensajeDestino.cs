using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MsjMensajeDestino
{
    public Guid Id { get; set; }

    public Guid MensajeId { get; set; }

    /// <summary>
    /// Contacto destino del mensaje
    /// </summary>
    public Guid ContactoDestinoId { get; set; }

    /// <summary>
    /// Fecha en la que el destinatario abre el mensaje recibido
    /// </summary>
    public DateTime? FechaApertura { get; set; }

    /// <summary>
    /// Fecha limite de termino de la tarea
    /// </summary>
    public DateTime? FechaFin { get; set; }

    public virtual GenContacto ContactoDestino { get; set; } = null!;

    public virtual MsjMensaje Mensaje { get; set; } = null!;
}
