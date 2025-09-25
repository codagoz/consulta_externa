using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisUserToken
{
    public Guid Id { get; set; }

    public Guid UserId { get; set; }

    public string? LoginProvider { get; set; }

    public string? Name { get; set; }

    public string? Value { get; set; }

    public virtual SisUsuario User { get; set; } = null!;
}
