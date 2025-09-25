using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

/// <summary>
/// En esta tabla se guardan los diferentes tipo de seguros que se tienen acordados entre el asegurador y la aseguradora o ente gestor. Este tipo de seguro determina los alcances en las prestaciones de los diferentes seguros tanto como en assistencia médica, asistencia en servicios complementarios, en medicamentos y otros
/// </summary>
public partial class AfilSeguroTipo
{
    public Guid Id { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    /// <summary>
    /// relaciona todas la propiedades que tiene un tipo de seguro por parte del asegurador y de la institucion aseguradora
    /// </summary>
    public List<Guid>? Etiquetas { get; set; }

    /// <summary>
    /// Los aseguradores pueden ser desde personas particulares, empleadores, instituciones publicas, aseguradores de largo plazo, en Bolivia la gestora
    /// </summary>
    public Guid AseguradorId { get; set; }

    public Guid EntegestorId { get; set; }

    /// <summary>
    /// CATEGORIAS: particulares, asegurado-seguridad social, convenio-ss,  convenio-organizaciones(SUE)
    /// 
    /// Tipo de afiliado ASEGURADOS TITULARES Y BENEFICIARIOS, tomar en cuenta para los covenios que permiten cuentas x cobrar.
    /// Extra seguro, Asegurado Ctas X Cobrar(transferencias).
    /// </summary>
    public Guid TipoSeguroId { get; set; }

    /// <summary>
    /// Se registra el tiempo de cesantia, en dias, o cobertura luego del ultimo pago de parte del asegurador, del empleador a la institucion que le brinda seguridad social
    /// </summary>
    public int TiempoCesantia { get; set; }

    public Guid CreadorId { get; set; }

    public string CreadorDesc { get; set; } = null!;

    public DateTime CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual ICollection<AfilAfiliado> AfilAfiliados { get; set; } = new List<AfilAfiliado>();

    public virtual ICollection<AfilPlanillaAporte> AfilPlanillaAportes { get; set; } = new List<AfilPlanillaAporte>();

    public virtual ICollection<AfilSeguroTipoEtiquetum> AfilSeguroTipoEtiqueta { get; set; } = new List<AfilSeguroTipoEtiquetum>();

    public virtual PerEntidad Asegurador { get; set; } = null!;

    public virtual PerPersonaJuridica Entegestor { get; set; } = null!;

    public virtual SisClasificadorDet TipoSeguro { get; set; } = null!;
}
