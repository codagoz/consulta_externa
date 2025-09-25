using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class GenUnidadMedidum
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    /// <summary>
    /// es el factor de conversión con la unidad de medica principal, por ejemplo del cm al metro es 100. 100cm hacen 1 metro
    /// </summary>
    public decimal? Factor { get; set; }

    public decimal? Redondeo { get; set; }

    public Guid CategoriaId { get; set; }

    public Guid? PadreId { get; set; }

    public List<Guid>? PadrePath { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AlmProductoServicio> AlmProductoServicios { get; set; } = new List<AlmProductoServicio>();

    public virtual SisClasificadorDet Categoria { get; set; } = null!;

    public virtual ICollection<GenUnidadMedidum> InversePadre { get; set; } = new List<GenUnidadMedidum>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaDet> MedLaboInformeEstudioPlantillaDets { get; set; } = new List<MedLaboInformeEstudioPlantillaDet>();

    public virtual GenUnidadMedidum? Padre { get; set; }
}
