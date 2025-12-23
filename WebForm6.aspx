<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm6.aspx.cs" Inherits="WebApplication5.WebForm6" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>歌曲管理</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>歌曲刪除列表</h2>
            
            <%-- 
               SqlDataSource 設定重點：
               1. DeleteCommand="sp_DeleteTrackWithCascade" (設定刪除要執行的 SP)
               2. DeleteCommandType="StoredProcedure" (告訴它是 SP)
            --%>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ChinookConnectionString %>" 
                
                SelectCommand="SELECT * FROM [EditSongDetails]"
                
                DeleteCommand="sp_DeleteSongDetails"
                DeleteCommandType="StoredProcedure">
                
                <DeleteParameters>
                    <asp:Parameter Name="TrackId" Type="Int32" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>

        <%-- 
           GridView 設定重點：
           1. DataKeyNames="TrackId" (一定要有，不然刪除時找不到 ID)
           2. AutoGenerateColumns="False" (我們自己設定欄位)
        --%>
        <asp:GridView ID="GridView1" runat="server" 
            AllowPaging="True" 
            AutoGenerateColumns="False" 
            DataKeyNames="TrackId" 
            DataSourceID="SqlDataSource1"
            CssClass="table" AllowSorting="True">
            
            <Columns>
                <%-- 這裡是刪除按鈕，為了加「確認視窗」，我們用 TemplateField --%>
                <asp:CommandField ShowDeleteButton="True" />

                <asp:BoundField DataField="TrackId" HeaderText="TrackId" ReadOnly="True" SortExpression="TrackId" />
                <asp:BoundField DataField="Song" HeaderText="Song" SortExpression="Song" />
                <asp:BoundField DataField="Composer" HeaderText="Composer" SortExpression="Composer" />
                <asp:BoundField DataField="Milliseconds" HeaderText="Milliseconds" SortExpression="Milliseconds" />
                <asp:BoundField DataField="Bytes" HeaderText="Bytes" SortExpression="Bytes" />
                <asp:BoundField DataField="UnitPrice" HeaderText="UnitPrice" SortExpression="UnitPrice" />
                <asp:BoundField DataField="ArtistName" HeaderText="ArtistName" SortExpression="ArtistName" />
                <asp:BoundField DataField="Album" HeaderText="Album" SortExpression="Album" />
                <asp:BoundField DataField="FileType" HeaderText="FileType" SortExpression="FileType" />
                <asp:BoundField DataField="Style" HeaderText="Style" SortExpression="Style" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>