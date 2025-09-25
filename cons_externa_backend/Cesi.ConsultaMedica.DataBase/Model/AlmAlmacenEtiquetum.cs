using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AlmAlmacenEtiquetum
{
    public Guid Id { get; set; }

    public Guid AlmacenId { get; set; }

    public Guid EtiquetaId { get; set; }

    public string? EtiquetaDesc { get; set; }

    public bool Activo { get; set; }

    public string? Observaciones { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AlmAlmacen Almacen { get; set; } = null!;

    public virtual GenEtiquetum Etiqueta { get; set; } = null!;
}
