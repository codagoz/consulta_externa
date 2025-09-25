using Cesi.ConsultaMedica.DataBase.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Historia.Clinica.Business.ClasificadorDet
{
    public class SisClasificadorDetBL
    {
        private readonly ConsultaMedicaContext _dbConection;
        public SisClasificadorDetBL(ConsultaMedicaContext afDb)
        {
            this._dbConection = afDb;
        }

        static public SisClasificadorDetBL Create(ConsultaMedicaContext afDb)
        {
            return new SisClasificadorDetBL(afDb);
        }

        //public async Task<ResponseM<List<SisClasificadorDetM>>> getListClasificador(Guid clasificadorId)
        //{
        //    ResponseM<List<SisClasificadorDetM>> resp = new ResponseM<List<SisClasificadorDetM>>(ResponseM<List<SisClasificadorDetM>>.INF_MSG, new List<SisClasificadorDetM>());
        //    IQueryable<SisClasificadorDetM> q = from c in _dbConection.SisClasificadorDets
        //                                        where c.SisClasificadorId == clasificadorId
        //                                        select new SisClasificadorDetM() { SisClasificadorId = c.SisClasificadorId, Codigo = c.Codigo, Descripcion = c.Descripcion, Id = c.Id, Nombre = c.Nombre };
        //   // var productobyDefault = new SisClasificadorDetM() { SisClasificadorId = -1, Codigo = "000", Descripcion = "--Seleccione--", Id = -1, Nombre = "--Seleccione--" };

        //    List<SisClasificadorDetM> listClasificadores = new List<SisClasificadorDetM>();
        //    //listClasificadores.Add(productobyDefault);
        //    // listClasificadores.AddRange(q.ToList());
        //    resp.Message = "Datos optenidos correctamente";
        //    resp.Data = q.ToList();

        //    return await Task.FromResult(resp);
        //}


       
    }
}
