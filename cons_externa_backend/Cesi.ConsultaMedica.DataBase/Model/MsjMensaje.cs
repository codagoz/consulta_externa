using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MsjMensaje
{
    public Guid Id { get; set; }

    public string? Asunto { get; set; }

    public string TextoMensaje { get; set; } = null!;

    /// <summary>
    /// código_mensaje es un código que ayuda a identificar el origen y el nro de mensaje desde ese origen por ejemplo uno de ventas podría ser VENT-121
    /// </summary>
    public string? Codigo { get; set; }

    public Guid? OrigenTipoId { get; set; }

    /// <summary>
    /// ID del origen a quien se asocia el mensaje, en el caso que sean mensajes asociados a a una venta se coloca el ID de la venta de producto.
    /// </summary>
    public Guid? OrigenId { get; set; }

    /// <summary>
    /// La prioridad puede ser; baja, muy baja, media, alta, muy alta
    /// </summary>
    public Guid? PrioridadMsgId { get; set; }

    public Guid ContactoOrigenId { get; set; }

    /// <summary>
    /// Indica que ya existe otro mensaje duplicado con el mismo asunto o tienen el mismo fin, el mismo objeto
    /// </summary>
    public Guid? DestinoDuplicadoId { get; set; }

    public Guid? PadreId { get; set; }

    /// <summary>
    /// camino del mensaje padre
    /// </summary>
    public List<Guid>? Path { get; set; }

    /// <summary>
    /// Clasifican el origen del mensaje, este puede ser por ejm Correo, Fax, Presencial
    /// </summary>
    public Guid TipoGrupoMensajeId { get; set; }

    /// <summary>
    /// Lista de productos y servicios con los que se relaciona los mensajes(la tarea asignada). Los Ids registrados en esta columna son los registrados y habilitados en msj_mensaje_prod_servicio
    /// </summary>
    public List<Guid>? MencionesProdServicios { get; set; }

    /// <summary>
    /// Cuando se menciona a una persona de la tabla contacto en un texto de una charla se registra en este campo
    /// </summary>
    public List<Guid>? MencionesContacto { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenContacto ContactoOrigen { get; set; } = null!;

    public virtual ICollection<MsjMensajeDestino> MsjMensajeDestinos { get; set; } = new List<MsjMensajeDestino>();

    public virtual SisClasificadorDet TipoGrupoMensaje { get; set; } = null!;
}
