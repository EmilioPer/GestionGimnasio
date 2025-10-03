<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Planes_Altas.aspx.cs" Inherits="GestionGimnasio.Planes_Altas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Alta de Planes</h2>
            <br />
            <br />
            Nombre de Plan : <asp:TextBox ID="TextBox1" runat="server" Width="139px"></asp:TextBox>
            <br />
            <br />
            Descripcion : <asp:TextBox ID="TextBox2" runat="server" Width="168px"></asp:TextBox>
            <br />
            <br />
            Precio Mensual $: <asp:TextBox ID="TextBox3" runat="server" style="margin-bottom: 0px" Width="137px"></asp:TextBox>
            <br />
            <br />
            <asp:Button ID="Button1" runat="server" Text="Guardar" OnClick="Button1_Click" />
            <asp:Label ID="Label1" runat="server"></asp:Label>
            <br />
            <asp:SqlDataSource ID="SqlPlanes" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT nombre_plan, descripcion, precio_mensual FROM Planes" InsertCommand="INSERT INTO Planes (nombre_plan,descripcion,precio_mensual) 
VALUES  (@nombre_plan,@descripcion,@precio_mensual)">
                <InsertParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="nombre_plan" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox2" Name="descripcion" PropertyName="Text" />
                    <asp:ControlParameter ControlID="TextBox3" Name="precio_mensual" PropertyName="Text" />
                </InsertParameters>
            </asp:SqlDataSource>
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Planes_consulta.aspx">VER PLANES </asp:HyperLink>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
            <br />
            <br />
        </div>
    </form>
</body>
</html>
