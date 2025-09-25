using Cesi.Common.Shared.Tokens.EvolucionClinica;
using Cesi.Common.Shared.Utils;
using Cesi.ConsultaMedica.Business.Model.EvolucionClinica;
using Cesi.ConsultaMedica.DataBase.Model;
using Microsoft.EntityFrameworkCore;
using Newtonsoft.Json;
using Sina.App.Historia.Clinica.Business.NotaEntradaSalida;
using Sina.App.Share.Model.EvolucionClinica;
using HotChocolate.Data;
using System.Text.Json;

namespace Sina.App.Historia.Clinica.GraphQL.Queries.Consulta
{
    [ExtendObjectType(OperationTypeNames.Query)]
    public class ConsultaMedicaQueries
    {
        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<MedHistoriaClinica> GetEvolucionClinica([Service] ConsultaMedicaContext context) => context.MedHistoriaClinicas;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<MedHistoriaClinica> GetEvolucionClinicaPlain([Service] ConsultaMedicaContext context) => context.MedHistoriaClinicas;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<CvOrdenCompraVentum> GetCompraVentaPlain([Service] ConsultaMedicaContext context) => context.CvOrdenCompraVenta;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<SisClasificador> GetSisClasificador([Service] ConsultaMedicaContext context) => context.SisClasificadors;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AlmProductoServicio> GetProductoServ([Service] ConsultaMedicaContext context) => context.AlmProductoServicios;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AlmEntradaSalidum> GetEntradaSalida([Service] ConsultaMedicaContext context) => context.AlmEntradaSalida;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<GenEtiquetum> GetEtiqueta([Service] ConsultaMedicaContext context) => context.GenEtiqueta;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AlmEntradaSalidaDet> GetEntradaSalidaDet([Service] ConsultaMedicaContext context) => context.AlmEntradaSalidaDets;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<SisClasificadorDet> GetSisClasificadorDet([Service] ConsultaMedicaContext context) => context.SisClasificadorDets;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AgendaEvento> GetAgendaEvent([Service] ConsultaMedicaContext context) => context.AgendaEventos;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<PerPersonaNatural> GetPersonaNatural([Service] ConsultaMedicaContext context) => context.PerPersonaNaturals;

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public async Task<IEnumerable<HistoriaClinicaM?>> GetHistoriaClinicaV2([Service] ConsultaMedicaContext context, Guid personaId)
        {
            var response = new List<HistoriaClinicaM>();
            using (var db = context)
            {
                Type typeCosultaDatos = typeof(ConsultaDatosM);
                var response1 = context.MedHistoriaClinicas.Where(h => h.PacienteId == personaId && h.TipoRegistroId == EvolucionClinicaTipoMedTks.ConsultaNueva).Select(h => new HistoriaClinicaM()
                {
                    Id = h.Id,
                    ConsultaMedica = new ConsultaM()
                    {
                        Id = h.Id,
                        FechaConsulta = h.FechaDoc,
                        Codigo = h.Codigo,
                        DatosEvolucion = JsonConvert.DeserializeObject(h.DatosEvolucion) as ConsultaDatosM,
                        //MedEvolucionClinicaDignosticoCies = h.DiagnosticoCie.ToList(),
                        PacienteId = personaId,
                        TipoRegistroId = personaId,
                        TipoRegistroDesc = h.TipoRegistro.Nombre,
                    }
                }).ToList();

                NotaEntradaSalidaBL notaEntradaSalida = NotaEntradaSalidaBL.Create(db);
                foreach (var item in response1)
                {
                    List<string> registrosCies = new List<string>();
                    List<CompraVentaM> farmacias = new List<CompraVentaM>();
                    List<CompraVentaM> laboratorios = new List<CompraVentaM>();
                    List<BajaMedicaM> bajasMedicas = new List<BajaMedicaM>();

                    foreach (var cies in item.ConsultaMedica.MedEvolucionClinicaDignosticoCies)
                    {
                        var ciesItem = db.MedDiagnosticoCies.Where(c => c.Id == cies.MedDiagnosticoCieId).FirstOrDefault();
                        if (ciesItem != null)
                        {
                            registrosCies.Add($"Cies: {ciesItem.Descipcion}");
                        }
                    }
                    //item.ConsultaMedica.DiagnosticoCiesDesc = registrosCies;

                    var hijos = db.MedHistoriaClinicas.Where(c => c.PadreId == item.ConsultaMedica.Id).ToList();
                    foreach (var evolucionClinica in hijos)
                    {
                        if (evolucionClinica.TipoRegistroId == EvolucionClinicaTipoMedTks.ConsultaNueva)
                        {

                        }
                        else if (evolucionClinica.TipoRegistroId == EvolucionClinicaTipoMedTks.RecetaMedica)
                        {
                            var farmacia = notaEntradaSalida.GetRecetaByEvolucionId(evolucionClinica.Id);
                            if (farmacia != null)
                            {
                                farmacias.Add(farmacia);
                            }
                        }
                        else if (evolucionClinica.TipoRegistroId == EvolucionClinicaTipoMedTks.RecetaMedica)
                        {
                            //var bajas = getBajaMedica(evolucionClinica.Id, db);
                            //if (bajas != null)
                            //{
                            //    bajasMedicas.Add(bajas);
                            //}
                        }
                        else
                        {

                        }
                    }


                    item.BajasMedicas = bajasMedicas;
                    item.Recetas = farmacias;
                }

                response.AddRange(response1);
            }

            return await Task.FromResult(response);
        }

        private IEnumerable<MedHistoriaClinica> getBajaMedica(Guid evolucionId, ConsultaMedicaContext context)
        {
            return context.MedHistoriaClinicas.Where(mec => mec.TipoRegistroId == Guid.Empty).ToList();
        }


        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<PerPersonaNatural> BuscarPacientes([Service] ConsultaMedicaContext context, string? param = "")
        {
            var nombreFiltro = ConverterString.paramFiltro(param);

            return context.PerPersonaNaturals.Where(afi => nombreFiltro.All(filtro => ((afi.Entidad.Nombre ?? "") + " "
                                                    + (afi.ApPaterno ?? "") + " "
                                                    + (afi.ApMaterno ?? "") + " "
                                                    + (afi.HcCodigo ?? "")).ToUpper().Contains(filtro.ToUpper())));
        }

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<MedDiagnosticoCie> findClasifIntEnfermedades([Service] ConsultaMedicaContext context, string? param = "")
        {
            var nombreFiltro = ConverterString.paramFiltro(param);
            return context.MedDiagnosticoCies.Where(afi => nombreFiltro.All(filtro => ((afi.Codigo) + " "
                                                    + (afi.Descipcion ?? "")).ToUpper().Contains(filtro.ToUpper()))).ToList();
        }

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AfilAfiliado> BuscarAfiliados([Service] ConsultaMedicaContext context, string? param = "")
        {
            var nombreFiltro = ConverterString.paramFiltro(param);

            return context.AfilAfiliados.Where(afi => nombreFiltro.All(filtro => (afi.Persona.Entidad.Nombre + " " + afi.Persona.ApPaterno + " " + afi.Persona.ApMaterno + " " + afi.CodigoMatricula).ToUpper().Contains(filtro.ToUpper())));
        }

        [UseProjection]
        [UseFiltering]
        [UseSorting]
        public IEnumerable<AlmProductoServicio> ProductoServicioList([Service] ConsultaMedicaContext context, string? param = "")
        {
            var nombreFiltro = param.Replace("-", "").Replace(":", "").Replace(".", "");
            // return context.AlmProductoServicios.Where(afi => nombreFiltro.All(filtro => ((afi.Codigo) + " "
            //                                         + (afi.Nombre ?? "")).ToUpper().Contains(filtro.ToUpper())));
            return context.AlmProductoServicios.Where(c => c.SearchVector.Matches(EF.Functions.PlainToTsQuery(param)));
           //var results = context.AlmProductoServicios.Where(t => EF.Functions.PlainToTsQuery("spanish", nombreFiltro).Matches(t.SearchVector));
        }
    }
}
