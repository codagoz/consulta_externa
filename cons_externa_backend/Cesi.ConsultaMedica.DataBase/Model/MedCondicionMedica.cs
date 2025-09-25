using System;
using System.Collections.Generic;

namespace Cesi.ConsultaMedica.DataBase.Model;

public partial class MedCondicionMedica
{
    /// <summary>
    /// Se registran todas las condiciones médicas de los afiliados: alergias, enfermedades cronicas, habitos que influyen en la salud, etc.
    /// </summary>
    public Guid Id { get; set; }

    public Guid CondicionMedicaId { get; set; }

    public Guid? PersonaNaturalId { get; set; }

    public Guid CreadorId { get; set; }

    public string? CreadorDesc { get; set; }

    public DateTime? CreadorFecha { get; set; }

    public Guid? ModificadorId { get; set; }

    public string? ModificadorDesc { get; set; }

    public DateTime? ModificadorFecha { get; set; }

    public virtual GenEtiquetum CondicionMedica { get; set; } = null!;

    public virtual PerPersonaNatural? PersonaNatural { get; set; }
}
