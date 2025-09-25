using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Guarla la relación entre el registro del afiliado y sus archivos que se usan para habilitar su atención en el seguro
/// </summary>
public partial class AfilAfiliadoArchivo
{
    public Guid Id { get; set; }

    public Guid AfiliadoId { get; set; }

    public Guid ArchivoId { get; set; }

    public virtual AfilAfiliado Afiliado { get; set; } = null!;

    public virtual ArchivoCache Archivo { get; set; } = null!;
}
