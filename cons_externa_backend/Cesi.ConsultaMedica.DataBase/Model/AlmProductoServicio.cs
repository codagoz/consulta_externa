using System;
using System.Collections.Generic;
using HotChocolate;
using NpgsqlTypes;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Almacena todos los datos de productos o servicios ofrecidos.
/// Para el caso de productos de tipo de servicios intangiles se deberá trabajar en conjunto con una agenda y cargo para registrar los servicios de acuerdo a una programación... pues muchos de ellos se prestan en un horario restrigido a una cantidad definida.
/// </summary>
public partial class AlmProductoServicio
{
    public Guid Id { get; set; }

    public string? Codigo { get; set; }

    public string? Nombre { get; set; }

    /// <summary>
    /// consulta, ecografias, rx, laboratorios?
    /// </summary>
    public bool EsServicio { get; set; }

    /// <summary>
    /// Para el caso de labotorio se describe la preparación para el estudio.
    /// Para farmacia describe la acción del medicamento
    /// </summary>
    public string? Texto1 { get; set; }

    public decimal? PrecioBase { get; set; }

    public Guid? PadreId { get; set; }

    /// <summary>
    /// este campo maneja el camino de los padres del registro.
    /// [padre10/padre3/padre4]
    /// de esta manera buscar un ancestro para un dato es mucho más sencillo
    /// </summary>
    public List<Guid>? PadrePath { get; set; }

    public Guid HojaProdServicioId { get; set; }

    /// <summary>
    /// Número que indica como se va a mostrar en al lista, el orden para ser mostrado en la UI
    /// </summary>
    public int? PesoOrden { get; set; }

    /// <summary>
    /// Realiza un conteo de las veces que selecciona este producto/servicio
    /// </summary>
    public int? ContadorUso { get; set; }

    public Guid UnidadMedidaId { get; set; }

    public Guid? CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }
    
    [GraphQLIgnore]
    public NpgsqlTsVector? SearchVector { get; set; }

    public int? AssiId { get; set; }

    public virtual ICollection<AdmCargoProdServicio> AdmCargoProdServicios { get; set; } = new List<AdmCargoProdServicio>();

    public virtual ICollection<AlmEntradaSalidaDet> AlmEntradaSalidaDets { get; set; } = new List<AlmEntradaSalidaDet>();

    public virtual ICollection<AlmProductoServicioEtiquetum> AlmProductoServicioEtiqueta { get; set; } = new List<AlmProductoServicioEtiquetum>();

    public virtual ICollection<CvOrdenCompraVentaDet> CvOrdenCompraVentaDets { get; set; } = new List<CvOrdenCompraVentaDet>();

    public virtual AlmHojaProdServicio HojaProdServicio { get; set; } = null!;

    public virtual ICollection<AlmProductoServicio> InversePadre { get; set; } = new List<AlmProductoServicio>();

    public virtual ICollection<MedLaboInformeEstudioPlantillaDet> MedLaboInformeEstudioPlantillaDets { get; set; } = new List<MedLaboInformeEstudioPlantillaDet>();

    public virtual AlmProductoServicio? Padre { get; set; }

    public virtual ICollection<ProdProductoServicioDiagnosticoCie> ProdProductoServicioDiagnosticoCies { get; set; } = new List<ProdProductoServicioDiagnosticoCie>();

    public virtual GenUnidadMedidum UnidadMedida { get; set; } = null!;
}
