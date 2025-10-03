<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Actividades_Alta.aspx.cs" Inherits="GestionGimnasio.Actividades_Alta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Alta de Actividades</h2>
        <p>
            Nombre de la&nbsp; actividad:<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </p>
        <p>
            Descripcion:<asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </p>
        <p>
            Dias de la semana:<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        </p>
        <p>
            Horario:<asp:TextBox ID="TextBox4" runat="server">00:00 - 00:00</asp:TextBox>
&nbsp;&nbsp;&nbsp; (hh:mm -hh:mm)</p>
        <p>
            Plan asignado
            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="nombre_plan" DataValueField="id_plan">
            </asp:DropDownList>
        </p>
        <p>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Guardar" />
&nbsp;&nbsp;&nbsp;
            <asp:Label ID="Label1" runat="server"></asp:Label>
        </p>
        <p>
            <asp:SqlDataSource ID="SqlActividades" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" InsertCommand="INSERT INTO Actividades (nombre_actividad,descripcion,dias,horario, id_plan) 
VALUES  (@nombre_actividad,@descripcion,@dias,@horario,@id_plan)" SelectCommand="SELECT Actividades.nombre_actividad, Actividades.descripcion, Actividades.dias, Actividades.horario, Planes.nombre_plan FROM Actividades INNER JOIN Planes ON Actividades.id_plan = Planes.id_plan">
                <InsertParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="nombre_actividad" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox2" Name="descripcion" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox3" Name="dias" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox4" Name="horario" PropertyName="Text" />
                    <asp:ControlParameter ControlID="DropDownList1" Name="id_plan" PropertyName="SelectedValue" />
                </InsertParameters>
            </asp:SqlDataSource>
        </p>
        <p>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYM_verplanes %>" SelectCommand="SELECT * FROM [Planes]"></asp:SqlDataSource>
        </p>
        <p>
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Actividades_Consulta.aspx.cs">CONSULTA</asp:HyperLink>
        </p>
        <p>
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
        </p>


    </form>
</body>
</html>
