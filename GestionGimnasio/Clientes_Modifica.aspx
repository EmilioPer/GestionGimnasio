<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Clientes_Modifica.aspx.cs" Inherits="GestionGimnasio.Clientes_Modifica" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Modificacion de Clientes</h2>
            <p>Ingrese DNI:
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </p>
            <p>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Buscar" />
                <asp:Label ID="Label1" runat="server"></asp:Label>
            </p>
            <p>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT * FROM [Clientes] WHERE ([dni] = @dni)" UpdateCommand="UPDATE Clientes SET dni = @dni, nombre = @nombre, apellido = @apellido, telefono = @telefono, direccion = @direccion, id_plan = @id_plan
WHERE (dni = @dni)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="TextBox1" Name="dni" PropertyName="Text" Type="Int32" />
                    </SelectParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="dni" />
                        <asp:ControlParameter ControlID="TextBox3" Name="nombre" PropertyName="Text" />
                        <asp:ControlParameter ControlID="TextBox4" Name="apellido" PropertyName="Text" />
                        <asp:ControlParameter ControlID="TextBox5" Name="telefono" PropertyName="Text" />
                        <asp:ControlParameter ControlID="TextBox6" Name="direccion" PropertyName="Text" />
                        <asp:ControlParameter ControlID="DropDownList1" Name="id_plan" PropertyName="SelectedValue" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </p>
            <p>Nuevo Nombre:<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </p>
            <p>Nuevo Apellido:<asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </p>
            <p>Nuevo Telefono:<asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </p>
            <p>Nuevo Direccion:<asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            </p>
            <p>Nuevo Plan Contratado:<asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="nombre_plan" DataValueField="id_plan">
                </asp:DropDownList>
&nbsp;no modificable </p>
            <p>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT * FROM [Planes]"></asp:SqlDataSource>
            </p>
            <p>
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Modificar" />
                <asp:Label ID="Label2" runat="server"></asp:Label>
            </p>
            <p>
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Cliente_Alta.aspx">ALTAS</asp:HyperLink>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Clientes_consulta.aspx">CONSULTA</asp:HyperLink>
&nbsp;&nbsp;&nbsp; &nbsp;
                <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Clientes_bajas.aspx">BAJAS</asp:HyperLink>
            &nbsp;&nbsp;&nbsp;
            </p>
            <p>
                <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
            </p>
            <p>&nbsp;</p></div>
    </form>
</body>
</html>
