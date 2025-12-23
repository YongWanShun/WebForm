<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm5.aspx.cs" Inherits="WebApplication5.WebForm5" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div></div>
            <asp:Label ID="Label2" runat="server" Text="輸入客戶號碼(Id)"></asp:Label>
            <asp:TextBox ID="txtCustomerId" runat="server" ></asp:TextBox>
        <asp:Label ID="Label1" runat="server" Text="輸入訂單金額"></asp:Label>
        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        <p>
        <asp:Button ID="btnCreate" runat="server" Text="建立發票" OnClick="btnCreate_Click"/>
        </p>
        <p>
            <asp:Label ID="lblMessage" runat="server" Text="Label"></asp:Label>
        </p>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ChinookConnectionString %>" SelectCommand="SELECT * FROM [v_AllCustomerOrders] WHERE ([CustomerId] = @CustomerId)">
            <SelectParameters>
                <asp:ControlParameter ControlID="txtCustomerId" DefaultValue="60" Name="CustomerId" PropertyName="Text" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="CustomerId,InvoiceId" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="CustomerId" HeaderText="CustomerId" ReadOnly="True" SortExpression="CustomerId" />
                <asp:BoundField DataField="CustomerName" HeaderText="CustomerName" ReadOnly="True" SortExpression="CustomerName" />
                <asp:BoundField DataField="InvoiceId" HeaderText="InvoiceId" ReadOnly="True" SortExpression="InvoiceId" />
                <asp:BoundField DataField="InvoiceDate" HeaderText="InvoiceDate" SortExpression="InvoiceDate" />
                <asp:BoundField DataField="Total" HeaderText="Total" SortExpression="Total" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>
