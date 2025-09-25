using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AdmSucursal
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public Guid EmpresaId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AdmCargo> AdmCargos { get; set; } = new List<AdmCargo>();

    public virtual ICollection<AlmAlmacen> AlmAlmacens { get; set; } = new List<AlmAlmacen>();

    public virtual PerPersonaJuridica Empresa { get; set; } = null!;
}
