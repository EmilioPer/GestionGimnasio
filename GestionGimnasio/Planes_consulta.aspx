<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Planes_consulta.aspx.cs" Inherits="GestionGimnasio.Planes_consulta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h1>Consulta de Planes</h1>
            <br />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT * FROM [Planes]" DeleteCommand="DELETE FROM Planes WHERE (id_plan = @id_plan)" InsertCommand="INSERT INTO Planes(nombre_plan, descripcion, precio_mensual) VALUES (@nombre_plan, @descripcion, @precio_mensual)" UpdateCommand="UPDATE Planes SET nombre_plan = @nombre_plan, descripcion = @descripcion, precio_mensual = @precio_mensual">
                <DeleteParameters>
                    <asp:ControlParameter ControlID="GridView1" Name="id_plan" PropertyName="SelectedValue" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:ControlParameter ControlID="GridView1" Name="nombre_plan" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="descripcion" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="precio_mensual" PropertyName="SelectedValue" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:ControlParameter ControlID="GridView1" Name="nombre_plan" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="descripcion" PropertyName="SelectedValue" />
                    <asp:ControlParameter ControlID="GridView1" Name="precio_mensual" PropertyName="SelectedValue" />
                </UpdateParameters>
            </asp:SqlDataSource>
&nbsp;<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyNames="id_plan" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" Height="255px" Width="715px">
                <Columns>
                    <asp:CommandField HeaderText=" Acciones" ShowDeleteButton="True" />
                    <asp:BoundField DataField="nombre_plan" HeaderText="Plan" SortExpression="nombre_plan" />
                    <asp:BoundField DataField="descripcion" HeaderText="Descripcion" SortExpression="descripcion" />
                    <asp:BoundField DataField="precio_mensual" HeaderText="Precio /Mes" SortExpression="precio_mensual" ApplyFormatInEditMode="True" />
                </Columns>
                <FooterStyle BackColor="White" ForeColor="#000066" />
                <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                <RowStyle ForeColor="#000066" />
                <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#007DBB" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#00547E" />
            </asp:GridView>
            <br />
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Planes_Altas.aspx">ALTAS</asp:HyperLink>
            <br />
            <br />
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
            <br />
        </div>
    </form>
</body>
</html>
