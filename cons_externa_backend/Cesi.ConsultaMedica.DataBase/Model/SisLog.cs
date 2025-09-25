using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class SisLog
{
    public Guid Id { get; set; }

    public string Registro { get; set; } = null!;

    public Guid EntidadId { get; set; }

    /// <summary>
    /// El identificador del registro en la BD del que se genera el registro, puede ser de cualquier ID de un registro de una tabla
    /// </summary>
    public Guid OrigenId { get; set; }

    /// <summary>
    /// El clasificador que indica de que tabla viene el dato de la columna origen_id
    /// </summary>
    public Guid OrigenTipoId { get; set; }

    public virtual SisClasificadorDet OrigenTipo { get; set; } = null!;
}
