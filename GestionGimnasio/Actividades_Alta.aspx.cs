using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Actividades_Alta : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                Label1.Text = "Nombre de actividad es obligatorio.";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox3.Text))
            {
                Label1.Text = "Debe indicar los dias ";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox4.Text))
            {
                Label1.Text = "Debe indicar horario ";
                return;
                      
            }
            this.SqlActividades.Insert();
            this.Label1.Text = "la actividad se dio de alta correctamente";

            // Limpiar campos
            this.TextBox1.Text = "";
            this.TextBox2.Text = "";
            this.TextBox3.Text = "";
            this.TextBox4.Text = "00:00 - 00:00";            
        }
    }
}