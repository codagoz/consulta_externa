using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class GenContacto
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    /// <summary>
    /// PUede ser de tipo persona, grupos, cargos, etc
    /// </summary>
    public Guid OritenTipoId { get; set; }

    /// <summary>
    /// almacena el identificador del registro de origen del contacto: puede ser el ID de entidad o del cargo
    /// </summary>
    public Guid OrigenId { get; set; }

    /// <summary>
    /// Indica si el contacto se refiere un cargo de una empresa o se trata de una entidad sea una empresa o persona
    /// </summary>
    public long EsEntidad { get; set; }

    /// <summary>
    /// Indica si es un email, un nro de celular, messenger facebook, etc
    /// </summary>
    public Guid TipoContactoDatoId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<GenContactoGrupoRel> GenContactoGrupoRels { get; set; } = new List<GenContactoGrupoRel>();

    public virtual ICollection<MsjMensajeDestino> MsjMensajeDestinos { get; set; } = new List<MsjMensajeDestino>();

    public virtual ICollection<MsjMensaje> MsjMensajes { get; set; } = new List<MsjMensaje>();

    public virtual SisClasificadorDet OritenTipo { get; set; } = null!;

    public virtual SisClasificadorDet TipoContactoDato { get; set; } = null!;
}
