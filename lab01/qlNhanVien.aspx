<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="qlNhanVien.aspx.cs" Inherits="lab01.qlNhanVien" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý nhân viên</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; font-size: 14px; }
        .card { border: 1px solid #b8daff; border-radius: 5px; margin-bottom: 20px; }
        .card-header { background: #cce5ff; color: #004085; padding: 10px 15px; font-weight: bold; }
        .card-body { padding: 15px; }
        .form-grid { width: 100%; border-collapse: collapse; }
        .form-grid td { padding: 6px 8px; }
        .form-control { width: 95%; padding: 5px; border: 1px solid #ccc; border-radius: 3px; }
        .btn { padding: 6px 14px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-success { background: #28a745; color: white; }
        .btn-secondary { background: #e9ecef; color: #333; }
        .req { color: red; }
        .msg { font-weight: bold; margin-top: 10px; display: block; }
        .grid-table { width: 100%; border-collapse: collapse; }
        .grid-table th { background: #cce5ff; color: #004085; padding: 8px; border: 1px solid #b8daff; }
        .grid-table td { padding: 8px; border: 1px solid #dee2e6; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <p><asp:HyperLink ID="hlBack" runat="server" NavigateUrl="~/Default.aspx">&laquo; Về trang chủ</asp:HyperLink></p>

        <!-- Form thêm nhân viên -->
        <div class="card">
            <div class="card-header">Thêm nhân viên mới</div>
            <div class="card-body">
                <table class="form-grid">
                    <tr>
                        <td style="width:15%;">Mã nhân viên <span class="req">*</span>:</td>
                        <td style="width:35%;"><asp:TextBox ID="txtMaNV" runat="server" CssClass="form-control"></asp:TextBox></td>
                        <td style="width:15%;">Địa chỉ:</td>
                        <td style="width:35%;"><asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Họ tên <span class="req">*</span>:</td>
                        <td><asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control"></asp:TextBox></td>
                        <td>Điện thoại:</td>
                        <td><asp:TextBox ID="txtDienThoai" runat="server" CssClass="form-control"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Ngày sinh:</td>
                        <td><asp:TextBox ID="txtNgaySinh" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox></td>
                        <td>Email:</td>
                        <td><asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Giới tính:</td>
                        <td>
                            <asp:RadioButtonList ID="rdGioiTinh" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Value="Nam" Selected="True">Nam</asp:ListItem>
                                <asp:ListItem Value="Nữ">Nữ</asp:ListItem>
                            </asp:RadioButtonList>
                        </td>
                        <td>Phòng ban <span class="req">*</span>:</td>
                        <td>
                            <asp:DropDownList ID="dlPhong" runat="server" DataSourceID="dsPhongBan" 
                                DataTextField="TenPhong" DataValueField="MaPhong" CssClass="form-control">
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="4" style="text-align:center; padding-top:12px;">
                            <asp:Button ID="btnThem" runat="server" Text=" Thêm nhân viên" CssClass="btn btn-success" OnClick="btnThem_Click" />
                            <asp:Button ID="btnLamMoi" runat="server" Text="Làm mới" CssClass="btn btn-secondary" OnClick="btnLamMoi_Click" CausesValidation="false" />
                        </td>
                    </tr>
                </table>
                <asp:Label ID="lblThongBao" runat="server" CssClass="msg"></asp:Label>
            </div>
        </div>

        <!-- Danh sách nhân viên -->
        <div class="card">
            <div class="card-header">Danh sách nhân viên</div>
            <div class="card-body">
                <asp:GridView ID="gvNhanVien" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="MaNV" DataSourceID="dsNhanVien" AllowPaging="True" PageSize="5" 
                    CssClass="grid-table" GridLines="None">
                    <Columns>
                        <asp:TemplateField HeaderText="#">
                            <AlternatingItemTemplate>
                                Mã NV
                            </AlternatingItemTemplate>
                            <EditItemTemplate>
                                Họ tên
                            </EditItemTemplate>
                            <FooterTemplate>
                                Giới tính
                            </FooterTemplate>
                            <HeaderTemplate>
                                Ngày sinh
                            </HeaderTemplate>
                            <ItemTemplate>#</ItemTemplate>
                            <ItemStyle HorizontalAlign="Center" Width="40px" />
                        </asp:TemplateField>
                        <asp:BoundField DataField="MaNV" HeaderText="Mã NV" ReadOnly="True" SortExpression="MaNV" />
                        <asp:BoundField DataField="HoTen" HeaderText="Họ tên" SortExpression="HoTen" />
                        <asp:BoundField DataField="NgaySinh" HeaderText="Ngày sinh" DataFormatString="{0:dd/MM/yyyy}" SortExpression="NgaySinh" />
                        <asp:TemplateField HeaderText="Giới tính">
                            <EditItemTemplate>
                                <asp:DropDownList ID="DropDownList1" runat="server" SelectedValue='<%# Bind("GioiTinh") %>'>
                                    <asp:ListItem>Nam</asp:ListItem>
                                    <asp:ListItem>Nữ</asp:ListItem>
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("GioiTinh") %>'></asp:Label>
                            </ItemTemplate>
</asp:TemplateField>

                        <asp:BoundField DataField="DiaChi" HeaderText="Địa chỉ" SortExpression="DiaChi" />
                        <asp:BoundField DataField="DienThoai" HeaderText="Điện thoại" SortExpression="DienThoai" />
                        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                     <asp:TemplateField HeaderText="Mã phòng" SortExpression="MaPhong">
                <ItemTemplate>
                     <%# Eval("MaPhong") %>
                     </ItemTemplate>
                         <EditItemTemplate>
                         <asp:DropDownList ID="ddlEditPhongBan" runat="server"
            DataSourceID="dsPhongBan"
            DataTextField="TenPhong"
            DataValueField="MaPhong"
            SelectedValue='<%# Bind("MaPhong") %>'>
        </asp:DropDownList>
    </EditItemTemplate>
</asp:TemplateField>

                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" EditText="Sửa" DeleteText="Xóa" UpdateText="Lưu" CancelText="Hủy" HeaderText="Thao tác" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- SqlDataSource Phòng ban -->
        <asp:SqlDataSource ID="dsPhongBan" runat="server" 
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" 
            SelectCommand="SELECT [MaPhong], [TenPhong] FROM [PhongBan]">
        </asp:SqlDataSource>

        <!-- SqlDataSource Nhân viên -->
        <asp:SqlDataSource ID="dsNhanVien" runat="server" 
            ConnectionString="<%$ ConnectionStrings:QLNhanVienConnectionString %>" 
            SelectCommand="SELECT * FROM [NhanVien]"
            DeleteCommand="DELETE FROM [NhanVien] WHERE [MaNV] = @MaNV" 
            InsertCommand="INSERT INTO [NhanVien] ([MaNV], [HoTen], [NgaySinh], [GioiTinh], [DiaChi], [DienThoai], [Email], [MaPhong]) VALUES (@MaNV, @HoTen, @NgaySinh, @GioiTinh, @DiaChi, @DienThoai, @Email, @MaPhong)" 
            UpdateCommand="UPDATE [NhanVien] SET [HoTen] = @HoTen, [NgaySinh] = @NgaySinh, [GioiTinh] = @GioiTinh, [DiaChi] = @DiaChi, [DienThoai] = @DienThoai, [Email] = @Email, [MaPhong] = @MaPhong WHERE [MaNV] = @MaNV">
            <DeleteParameters>
                <asp:Parameter Name="MaNV" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="MaNV" Type="String" />
                <asp:Parameter Name="HoTen" Type="String" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="GioiTinh" Type="String" />
                <asp:Parameter Name="DiaChi" Type="String" />
                <asp:Parameter Name="DienThoai" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="MaPhong" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="HoTen" Type="String" />
                <asp:Parameter DbType="Date" Name="NgaySinh" />
                <asp:Parameter Name="GioiTinh" Type="String" />
                <asp:Parameter Name="DiaChi" Type="String" />
                <asp:Parameter Name="DienThoai" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="MaPhong" Type="String" />
                <asp:Parameter Name="MaNV" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
