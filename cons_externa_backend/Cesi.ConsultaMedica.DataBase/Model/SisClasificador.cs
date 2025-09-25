using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisClasificador
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    public bool Editable { get; set; }

    public int? AssiDbId { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<SisClasificadorDet> SisClasificadorDets { get; set; } = new List<SisClasificadorDet>();
}
