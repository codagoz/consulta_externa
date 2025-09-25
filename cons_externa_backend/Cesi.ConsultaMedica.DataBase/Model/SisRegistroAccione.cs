using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisRegistroAccione
{
    public Guid Id { get; set; }

    public string EventTexto { get; set; } = null!;

    public Guid AccionId { get; set; }

    public Guid UsuarioId { get; set; }

    public string? UsuarioDesc { get; set; }

    public DateTime FechaReg { get; set; }

    public virtual SisClasificadorDet Accion { get; set; } = null!;

    public virtual SisUsuario Usuario { get; set; } = null!;
}
