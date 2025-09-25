using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class AdmCargo
{
    public Guid Id { get; set; }

    public string? Nombre { get; set; }

    public string? Descripcion { get; set; }

    public Guid EmpresaId { get; set; }

    public Guid? DependenciaPadreId { get; set; }

    public Guid SucursalId { get; set; }

    /// <summary>
    /// Se puede etiquetar Tipo Cargo como de areas, de trabajo, los comites institucionales.
    /// </summary>
    public List<Guid> Etiquetas { get; set; } = null!;

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AdmCargoEtiquetum> AdmCargoEtiqueta { get; set; } = new List<AdmCargoEtiquetum>();

    public virtual ICollection<AdmCargoProdServicio> AdmCargoProdServicios { get; set; } = new List<AdmCargoProdServicio>();

    public virtual ICollection<AdmPersonaCargo> AdmPersonaCargos { get; set; } = new List<AdmPersonaCargo>();

    public virtual AdmCargo? DependenciaPadre { get; set; }

    public virtual ICollection<DocDocumentoDestino> DocDocumentoDestinos { get; set; } = new List<DocDocumentoDestino>();

    public virtual ICollection<DocDocumentoEtiquetum> DocDocumentoEtiqueta { get; set; } = new List<DocDocumentoEtiquetum>();

    public virtual PerPersonaJuridica Empresa { get; set; } = null!;

    public virtual ICollection<AdmCargo> InverseDependenciaPadre { get; set; } = new List<AdmCargo>();

    public virtual AdmSucursal Sucursal { get; set; } = null!;
}
