using Cesi.Common.Shared.Model;
using Cesi.Common.Shared.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sina.App.Share.Model.Patient
{
    public class PatientM: BaseM
    {
        public int Document { get; set; }
        public string Names { get; set; }
        public string MedicalRecordNumbre { get; set; }
        public string Age { get; set; }
        public string Allergies { get; set; }
        public string BloodType { get; set; }
        public string Registration { get; set; }
        public bool Robot { get; set; }
        public string? Addres { get; set; }
    }
}
