using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisUserRole
{
    public Guid Id { get; set; }

    public Guid UserId { get; set; }

    public Guid RolId { get; set; }

    public string? RolDesc { get; set; }

    public bool Activo { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual SisRol Rol { get; set; } = null!;

    public virtual SisUsuario User { get; set; } = null!;
}
