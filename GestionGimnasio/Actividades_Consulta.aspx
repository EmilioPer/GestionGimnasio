<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Actividades_Consulta.aspx.cs" Inherits="GestionGimnasio.Actividades_Consulta" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
              <div>
          <h2>  Consulta de Actividades del Gimnasio</h2>
                  <p>  Seleccione la actividad a consultar
                      <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="nombre_actividad" DataValueField="id_actividad">
                      </asp:DropDownList>
                  </p>
                  <p>  
                      <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Mostrar" />
                  </p>
                  <p>  
                      <asp:Label ID="Label1" runat="server"></asp:Label>
                  </p>
                  <p>  
                      <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT Actividades.id_actividad as Codigo,Actividades.nombre_actividad, Actividades.descripcion, Actividades.dias, Actividades.horario, Planes.nombre_plan FROM Actividades INNER JOIN Planes ON Actividades.id_plan = Planes.id_plan WHERE (Actividades.id_actividad = @id_actividad)">
                          <SelectParameters>
                              <asp:ControlParameter ControlID="DropDownList1" Name="id_actividad" PropertyName="SelectedValue" />
                          </SelectParameters>
                      </asp:SqlDataSource>
                  </p>
                  <p>  
                      <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:DB_GYMConnectionString %>" SelectCommand="SELECT * FROM [Actividades]"></asp:SqlDataSource>
                  </p>
                  <p>  
                      <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Actividades_Alta.aspx.cs">ALTA</asp:HyperLink>
                  </p>
                  <p>  
                      <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Home.aspx">VOLVER AL INICIO</asp:HyperLink>
                  </p>
              </div>
    </form>
</body>
</html>
