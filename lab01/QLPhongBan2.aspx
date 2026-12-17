<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QLPhongBan2.aspx.cs" Inherits="lab01.QLPhongBan2" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý phòng ban</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; font-size: 14px; }
        .card { border: 1px solid #b8daff; border-radius: 5px; margin-bottom: 20px; }
        .card-header { background: #cce5ff; color: #004085; padding: 10px 15px; font-weight: bold; }
        .card-body { padding: 15px; }
        .form-control { padding: 6px; border: 1px solid #ccc; border-radius: 3px; min-width: 250px; }
        .grid-table { width: 100%; border-collapse: collapse; }
        .grid-table th { background: #cce5ff; color: #004085; padding: 8px; border: 1px solid #b8daff; }
        .grid-table td { padding: 8px; border: 1px solid #dee2e6; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <p><asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Default.aspx">&laquo; Về trang chủ</asp:HyperLink></p>

        <div class="card">
            <div class="card-header">Chọn phòng ban để xem nhân viên</div>
            <div class="card-body">
                <strong>Phòng ban: </strong>
                <asp:DropDownList ID="dlPhongBan" runat="server" AutoPostBack="True" 
                    DataSourceID="dsPhongBan" DataTextField="TenPhong" DataValueField="MaPhong" 
                    CssClass="form-control">
                </asp:DropDownList>
            </div>
        </div>

        <div class="card">
            <div class="card-header">Danh sách nhân viên thuộc phòng ban</div>
            <div class="card-body">
                <asp:GridView ID="gvNhanVienPhongBan" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="MaNV" DataSourceID="dsNhanVienPhongBan" 
                    CssClass="grid-table" GridLines="None" EmptyDataText="Phòng ban này chưa có nhân viên.">
                    <Columns>
                        <asp:TemplateField HeaderText="#">
                            <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
                            <ItemStyle HorizontalAlign="Center" Width="40px" />
                        </asp:TemplateField>
                        <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" />
                        <asp:BoundField DataField="HoTen" HeaderText="Họ tên" />
                        <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="GioiTinh" HeaderText="Giới tính" />
                        <asp:BoundField DataField="DiaChi" HeaderText="Địa chỉ" />
                        <asp:BoundField DataField="DienThoai" HeaderText="Điện thoại" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- SqlDataSource 1: Danh sách phòng ban -->
        <asp:SqlDataSource ID="dsPhongBan" runat="server" 
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString2 %>" 
            SelectCommand="SELECT * FROM [PhongBan]">
        </asp:SqlDataSource>

        <!-- SqlDataSource 2: Lọc nhân viên theo phòng ban -->
        <asp:SqlDataSource ID="dsNhanVienPhongBan" runat="server" 
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" 
            SelectCommand="SELECT * FROM [NhanVien] WHERE ([MaPhong] = @MaPhong)">
            <SelectParameters>
                <asp:ControlParameter ControlID="dlPhongBan" Name="MaPhong" PropertyName="SelectedValue" Type="String" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
