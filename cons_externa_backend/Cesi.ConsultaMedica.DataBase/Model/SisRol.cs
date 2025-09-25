using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisRol
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    public Guid? Estado { get; set; }

    public string? NombreNormalizado { get; set; }

    public DateTime? ConcurrencyStamp { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<SisRolClaim> SisRolClaims { get; set; } = new List<SisRolClaim>();

    public virtual ICollection<SisUserRole> SisUserRoles { get; set; } = new List<SisUserRole>();
}
