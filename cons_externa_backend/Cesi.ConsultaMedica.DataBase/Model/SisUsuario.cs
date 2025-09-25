using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisUsuario
{
    public Guid Id { get; set; }

    public string UserName { get; set; } = null!;

    public string? UserNameNormalizado { get; set; }

    public string? Clave { get; set; }

    public string? PasswordHash { get; set; }

    public DateTime? FechaContrasenia { get; set; }

    public string? Email { get; set; }

    public string? EmailNormalizado { get; set; }

    public string? SecurityStamp { get; set; }

    public string? ConcurrencyStamp { get; set; }

    public string? PhoneNumber { get; set; }

    public DateTime? LockoutEnd { get; set; }

    public int? AccessFailedCount { get; set; }

    public bool? EmailConfirmed { get; set; }

    public bool? LockoutEnabled { get; set; }

    public bool? TwoFactorEnabled { get; set; }

    public bool? PhoneNumberConfirmed { get; set; }

    public Guid? PersonaNaturalId { get; set; }

    public Guid? OrganizacionId { get; set; }

    public string? RecoveryKey { get; set; }

    public DateTime? RecoveryKeyEnd { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AgendaReserva> AgendaReservas { get; set; } = new List<AgendaReserva>();

    public virtual ICollection<DocDocumento> DocDocumentos { get; set; } = new List<DocDocumento>();

    public virtual PerPersonaJuridica? Organizacion { get; set; }

    public virtual PerPersonaNatural? PersonaNatural { get; set; }

    public virtual ICollection<SisRegistroAccione> SisRegistroAcciones { get; set; } = new List<SisRegistroAccione>();

    public virtual ICollection<SisUserClaim> SisUserClaims { get; set; } = new List<SisUserClaim>();

    public virtual ICollection<SisUserLogin> SisUserLogins { get; set; } = new List<SisUserLogin>();

    public virtual ICollection<SisUserRole> SisUserRoles { get; set; } = new List<SisUserRole>();

    public virtual ICollection<SisUserToken> SisUserTokens { get; set; } = new List<SisUserToken>();
}
