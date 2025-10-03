using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestionGimnasio
{
    public partial class Planes_Altas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TextBox1.Text))
            {
                Label1.Text = "Nombre del Plan obligatorio.";
                return;
            }
            if (!System.Text.RegularExpressions.Regex.IsMatch(TextBox3.Text, @"^\d+$"))
            {
                Label1.Text = "EL Precio Mensual debe contener solo números";
                return;
            }
            if (string.IsNullOrWhiteSpace(TextBox3.Text))
            {
                Label1.Text = "EL Precio Mensual debe tener un valor  ";
                return;
            }
            this.SqlPlanes.Insert();
            this.Label1.Text = "la actividad se dio de alta correctamente";

            // Limpiar campos
            this.TextBox1.Text = "";
            this.TextBox2.Text = "";
            this.TextBox3.Text = "";
        }
    }
}