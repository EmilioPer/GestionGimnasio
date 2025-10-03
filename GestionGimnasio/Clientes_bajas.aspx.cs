using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Clientes_bajas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int cantidad= this.SqlDataSource1.Delete();
            if (this.TextBox1.Text == "")
                this.Label1.Text = "Debe ingresar un DNI";
            else
            if (cantidad == 1)
                this.Label1.Text = "Cliente dado de baja correctamente";

            else Label1.Text = "No se encontro cliente ";
           
        }
    }
}