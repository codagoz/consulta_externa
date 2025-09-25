using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Aqui se agrupan todos los valores normales en diferentes rangos. Las reglas se van a aplicar según la posición de la valoración, una tras otra
/// </summary>
public partial class MedLaboInformeEstudioPlantillaValRefDet
{
    public Guid Id { get; set; }

    /// <summary>
    /// El valor normal que se le asigna al estudio entre los rangos desde-hasta.
    /// </summary>
    public string? ValorNormal { get; set; }

    public string? DesdeValor { get; set; }

    public Guid DesdeTipoId { get; set; }

    public string? HastaValor { get; set; }

    public Guid HastaTipoId { get; set; }

    public int PosiciónValoracion { get; set; }

    public Guid LaboInformeEstudioPlantillaDetId { get; set; }

    /// <summary>
    /// Es el tipo de valoración que se va a realizar, la idea es que por ejemplo si tienen valoración por edad, entonces se tomaran los valores desde-hasta para, tal vez, resaltar el valor que queda dentro del rango, para que el que lea los resultados lo ubique más rapido dentro de la lista
    /// </summary>
    public Guid ValoracionTipoId { get; set; }

    public virtual SisClasificadorDet DesdeTipo { get; set; } = null!;

    public virtual SisClasificadorDet HastaTipo { get; set; } = null!;

    public virtual MedLaboInformeEstudioPlantillaDet LaboInformeEstudioPlantillaDet { get; set; } = null!;
}
