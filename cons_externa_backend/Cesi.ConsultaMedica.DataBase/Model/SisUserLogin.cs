using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisUserLogin
{
    public Guid Id { get; set; }

    public Guid UserId { get; set; }

    public string? LoginProvider { get; set; }

    public Guid? ProviderKey { get; set; }

    public string? ProviderDisplayName { get; set; }

    public virtual SisUsuario User { get; set; } = null!;
}
