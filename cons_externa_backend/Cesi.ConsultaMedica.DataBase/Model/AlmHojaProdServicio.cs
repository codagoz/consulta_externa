using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Contiene las propuestas de servicio de todos los que venden servicios al seguro, además de contener la hoja de costos del seguro mismos.
/// La hoja de costos deberia ser actualizada cada cierto tiempo, para lo que deberia tener una funcionalidad de copia de la hoja de costo para ser editada y generar históricos de cambios
/// </summary>
public partial class AlmHojaProdServicio
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    /// <summary>
    /// fcha de inicio cuando se aplica la hoja de costos
    /// </summary>
    public DateTime FechaIni { get; set; }

    /// <summary>
    /// fecha final de aplicación de la hoja de costos.
    /// </summary>
    public DateTime FechaFin { get; set; }

    public string? Descripcion { get; set; }

    /// <summary>
    /// cuando la hoja de costos no tiene fin de aplciación, por lo general su uso sería para la propia entidad aseguradora.
    /// </summary>
    public bool Indefinido { get; set; }

    public Guid ProveedorId { get; set; }

    /// <summary>
    /// puede indicar que es sólo para estudiantes, sólo para un grupo de asegurados especifico, o de uso general, etc.
    /// </summary>
    public Guid TipoId { get; set; }

    public Guid EmpresaPropietariaId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificarDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AlmProductoServicio> AlmProductoServicios { get; set; } = new List<AlmProductoServicio>();

    public virtual PerPersonaJuridica EmpresaPropietaria { get; set; } = null!;

    public virtual PerEntidad Proveedor { get; set; } = null!;

    public virtual SisClasificadorDet Tipo { get; set; } = null!;
}
