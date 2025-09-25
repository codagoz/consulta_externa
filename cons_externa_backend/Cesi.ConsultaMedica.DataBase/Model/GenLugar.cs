using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class GenLugar
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? NombreOficial { get; set; }

    public string? CodigoIsoA2 { get; set; }

    public string? CodigoIsoA3 { get; set; }

    /// <summary>
    /// si es pais, departamento, provincia, etc
    /// </summary>
    public Guid TipoId { get; set; }

    public Guid? PadreId { get; set; }

    public List<Guid>? PadrePath { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<AfilAfiliado> AfilAfiliados { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilPlanillaAporteDet> AfilPlanillaAporteDets { get; set; } = new List<AfilPlanillaAporteDet>();

    public virtual ICollection<GenLugar> InversePadre { get; set; } = new List<GenLugar>();

    public virtual GenLugar? Padre { get; set; }

    public virtual ICollection<PerPersonaNatural> PerPersonaNaturalDocIdentidadExps { get; set; } = new List<PerPersonaNatural>();

    public virtual ICollection<PerPersonaNatural> PerPersonaNaturalLugarNacimientos { get; set; } = new List<PerPersonaNatural>();

    public virtual SisClasificadorDet Tipo { get; set; } = null!;
}
