using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// Aqui se registran las orden de entrega y los documentos de entregas.
/// </summary>
public partial class AlmEntradaSalidum
{
    public Guid Id { get; set; }

    public string? Codigo { get; set; }

    public bool EsEntrada { get; set; }

    public DateTime FechaDoc { get; set; }

    public Guid ProveedorId { get; set; }

    public string ProveedorDesc { get; set; } = null!;

    public Guid ReceptorId { get; set; }

    public string ReceptorDesc { get; set; } = null!;

    public Guid? CvOrdenCompraVentaId { get; set; }

    public Guid TipoId { get; set; }

    public Guid AlmacenId { get; set; }

    public Guid EstadoId { get; set; }

    public Guid? OrigenTipoId { get; set; }

    /// <summary>
    /// Para las ordenes de laboratorio, orden de imagen, orden de odontología.
    /// </summary>
    public Guid? OrigenId { get; set; }

    public string? Observaciones { get; set; }

    public Guid? AfiliadoId { get; set; }

    public DateOnly? FechaVenc { get; set; }

    public Guid EmpresaPropietariaId { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual AfilAfiliado? Afiliado { get; set; }

    public virtual ICollection<AlmEntradaSalidaDet> AlmEntradaSalidaDets { get; set; } = new List<AlmEntradaSalidaDet>();

    public virtual AlmAlmacen Almacen { get; set; } = null!;

    public virtual CvOrdenCompraVentum? CvOrdenCompraVenta { get; set; }

    public virtual PerPersonaJuridica EmpresaPropietaria { get; set; } = null!;

    public virtual SisClasificadorDet? OrigenTipo { get; set; }

    public virtual PerEntidad Proveedor { get; set; } = null!;

    public virtual PerEntidad Receptor { get; set; } = null!;

    public virtual SisClasificadorDet Tipo { get; set; } = null!;
}
