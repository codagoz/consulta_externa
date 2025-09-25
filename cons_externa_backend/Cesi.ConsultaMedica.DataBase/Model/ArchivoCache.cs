using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class ArchivoCache
{
    public Guid Id { get; set; }

    /// <summary>
    /// dirección donde buscar los archivos, incluye el nombre del archivo, el path se completa con el que se guarda en origen_tipo_id, donde en la columna descripción se indica la dirección en donde se guarda el archivo.
    /// </summary>
    public string Path { get; set; } = null!;

    /// <summary>
    /// Es el nombre con el que se muestra el archivo en la vista del usuario
    /// </summary>
    public string? Nombre { get; set; }

    public bool Activo { get; set; }

    /// <summary>
    /// Indica si los archivos son carnet de identidad, comprobante de nit, etc. Depende de donde es el origen del archivo
    /// </summary>
    public Guid TipoId { get; set; }

    public Guid? OrigenId { get; set; }

    public Guid OrigenTipoId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AfilAfiliadoArchivo> AfilAfiliadoArchivos { get; set; } = new List<AfilAfiliadoArchivo>();

    public virtual SisClasificadorDet OrigenTipo { get; set; } = null!;

    public virtual SisClasificadorDet Tipo { get; set; } = null!;

    public virtual ICollection<MedHistoriaClinica> EvolucionClinicas { get; set; } = new List<MedHistoriaClinica>();
}
