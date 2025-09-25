using Cesi.ConsultaMedica.Business.Model.EvolucionClinica;
using Cesi.ConsultaMedica.DataBase.Model;
using Codagoz.Common.Response;
using Sina.App.Share.Model.GenClasificadorDet;

namespace Sina.App.Historia.Clinica.Business.GenClasificador
{
    public class GenClasificadorBL
    {
        private readonly ConsultaMedicaContext _afDb;

        public GenClasificadorBL(ConsultaMedicaContext afDb)
        {
            this._afDb = afDb;
        }

        static public GenClasificadorBL Create(ConsultaMedicaContext afDb)
        {
            return new GenClasificadorBL(afDb);
        }

        public async Task<ResponseM<List<SisClasificadorDetM>>> getListClasificador(Guid clasificadorId)

        {
            //return await Task.FromResult(resp);
            ResponseM<List<SisClasificadorDetM>> resp = new ResponseM<List<SisClasificadorDetM>>(ResponseM<List<SisClasificadorDetM>>.INF_MSG,new List<SisClasificadorDetM>());
            IQueryable<SisClasificadorDetM> q = from c in _afDb.SisClasificadorDets
                                                where c.SisClasificadorId == clasificadorId
                                                select new SisClasificadorDetM() { ClasificadorId = c.SisClasificadorId, Descripcion = c.Descripcion, Id = c.Id, Nombre = c.Nombre };
            resp.Message = "Datos optenidos Correctamente";

            //var list= this._afDb.GenClasificadors.Where(t=>t.Id==2).Select(t=>)

            resp.Data= q.ToList();
            return await Task.FromResult(resp);
        }



    }
}
