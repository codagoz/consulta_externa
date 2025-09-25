using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class GenContactoGrupoRel
{
    public Guid Id { get; set; }

    public Guid GenContactoId { get; set; }

    public Guid GenContactoGrupoId { get; set; }

    public virtual GenContacto GenContacto { get; set; } = null!;
}
