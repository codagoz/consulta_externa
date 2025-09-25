using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedLaboInformeEstudioPlantillaDet
{
    public Guid Id { get; set; }

    public string? Descripcion { get; set; }

    /// <summary>
    /// Si es texto, enterio, decimal, selección, etc
    /// </summary>
    public Guid TipoDatoId { get; set; }

    public Guid ProductoServicioId { get; set; }

    public Guid PadreId { get; set; }

    /// <summary>
    /// este campo maneja el camino de los padres del registro.
    /// [padre10/padre3/padre4]
    /// de esta manera buscar un ancestro para un dato es mucho más sencillo
    /// </summary>
    public List<Guid>? PadrePath { get; set; }

    public Guid UnidadMedidaId { get; set; }

    public virtual ICollection<MedLaboInformeEstudioPlantillaDet> InversePadre { get; set; } = new List<MedLaboInformeEstudioPlantillaDet>();

    public virtual ICollection<MedLaboInformeEstudioDet> MedLaboInformeEstudioDets { get; set; } = new List<MedLaboInformeEstudioDet>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaValRefDet> MedLaboInformeEstudioPlantillaValRefDets { get; set; } = new List<MedLaboInformeEstudioPlantillaValRefDet>();

    public virtual MedLaboInformeEstudioPlantillaDet Padre { get; set; } = null!;

    public virtual AlmProductoServicio ProductoServicio { get; set; } = null!;

    public virtual SisClasificadorDet TipoDato { get; set; } = null!;

    public virtual GenUnidadMedidum UnidadMedida { get; set; } = null!;
}
