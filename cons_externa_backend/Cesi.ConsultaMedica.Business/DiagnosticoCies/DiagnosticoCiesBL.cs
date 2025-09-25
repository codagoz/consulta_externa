using Cesi.ConsultaMedica.DataBase.Model;
using Codagoz.Common.Response;
using Sina.App.Historia.Clinica.Business.ClasificadorDet;
using Sina.App.Share.Model.DiagnosticoCie;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Historia.Clinica.Business.DiagnosticoCies
{
    public class DiagnosticoCiesBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public DiagnosticoCiesBL(ConsultaMedicaContext afDb)
        {
            this._dbConection = afDb;
        }

        static public DiagnosticoCiesBL Create(ConsultaMedicaContext afDb)
        {
            return new DiagnosticoCiesBL(afDb);
        }

        public async Task<ResponseM<List<DiagnosticoCiesM>>> BuscarDiagnosticoCies(string param)
        {
            int pageNumber = 0; //cambia este valor para tener diferentes grupos de reesultados
            ResponseM<List<DiagnosticoCiesM>> resp = new ResponseM<List<DiagnosticoCiesM>>(ResponseM<List<DiagnosticoCiesM>>.INF_MSG, new List<DiagnosticoCiesM>());
            IQueryable<DiagnosticoCiesM> q = (from c in _dbConection.MedDiagnosticoCies
                                                where c.Codigo.ToUpper().Contains(param.ToUpper()) || c.Descipcion.ToUpper().Contains(param.ToUpper())
                                                orderby c.Descipcion
                                             select new DiagnosticoCiesM() {Id=c.Id,Codigo=c.Codigo,Descripcion=c.Descipcion}).Skip(pageNumber*10).Take(10);
                                             
            
            resp.Message = "Datos optenidos correctamente";
            resp.Data = q.ToList();

            return await Task.FromResult(resp);
        }

    }
}
