using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AlmAlmacen
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    public Guid SucursalId { get; set; }

    public Guid? CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public Guid EmpresaPropietariaId { get; set; }

    public virtual ICollection<AlmAlmacenEtiquetum> AlmAlmacenEtiqueta { get; set; } = new List<AlmAlmacenEtiquetum>();

    public virtual ICollection<AlmEntradaSalidum> AlmEntradaSalida { get; set; } = new List<AlmEntradaSalidum>();

    public virtual ICollection<CvOrdenCompraVentum> CvOrdenCompraVenta { get; set; } = new List<CvOrdenCompraVentum>();

    public virtual PerPersonaJuridica EmpresaPropietaria { get; set; } = null!;

    public virtual AdmSucursal Sucursal { get; set; } = null!;
}
