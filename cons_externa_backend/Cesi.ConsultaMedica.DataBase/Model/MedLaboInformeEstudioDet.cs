using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedLaboInformeEstudioDet
{
    public Guid Id { get; set; }

    public string? Descripcion { get; set; }

    public string Valor { get; set; } = null!;

    public decimal? ValorRefUp { get; set; }

    public decimal? ValorRefDown { get; set; }

    /// <summary>
    /// Si es texto, enterio, decimal, selección, etc
    /// </summary>
    public Guid TipoDatoId { get; set; }

    public Guid AlmEntradaSalidaDetId { get; set; }

    public Guid InformeLaboratorioId { get; set; }

    public Guid UnidadMedidaId { get; set; }

    public string UnidadMedidaDesc { get; set; } = null!;

    public virtual AlmEntradaSalidaDet AlmEntradaSalidaDet { get; set; } = null!;

    public virtual MedLaboInformeEstudioPlantillaDet AlmEntradaSalidaDetNavigation { get; set; } = null!;

    public virtual MedHistoriaClinica InformeLaboratorio { get; set; } = null!;

    public virtual SisClasificadorDet TipoDato { get; set; } = null!;
}
