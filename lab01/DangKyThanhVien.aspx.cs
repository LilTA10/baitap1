using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class DangKyThanhVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlNgay.Items.Add(new ListItem("Ngày", ""));
                for (int i = 1; i <= 31; i++)
                {
                    ddlNgay.Items.Add(new ListItem(i.ToString("00"), i.ToString()));
                }

                ddlThang.Items.Add(new ListItem("Tháng", ""));
                for (int i = 1; i <= 12; i++)
                {
                    ddlThang.Items.Add(new ListItem(i.ToString("00"), i.ToString()));
                }

                ddlNam.Items.Add(new ListItem("Năm", ""));
                for (int i = DateTime.Now.Year; i >= 1950; i--)
                {
                    ddlNam.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }
            }
        }

            protected void btnDangKy_Click(object sender, EventArgs e)
            {
                if (!Page.IsValid)
                {
                    return;
                }

                string tenDN = HttpUtility.HtmlEncode(txtTenDN.Text.Trim());
                string hoTen = HttpUtility.HtmlEncode(txtHoTen.Text.Trim());
                string ngaySinh = ddlNgay.SelectedValue + "/" + ddlThang.SelectedValue + "/" + ddlNam.SelectedValue;
                string gioiTinh = HttpUtility.HtmlEncode(ddlNgay.SelectedValue);
                string email = HttpUtility.HtmlEncode(txtEmail.Text.Trim());
                string thuNhap = string.IsNullOrWhiteSpace(txtThuNhap.Text)
                    ? "0"
                    : int.Parse(txtThuNhap.Text.Trim()).ToString("#,##0") + " VNĐ";


                string ketQua = "<div class='ho-so-box'>";
                ketQua += "<ul>";
                ketQua += "<li>Tên đăng nhập: <b>" + tenDN + "</b></li>";
                ketQua += "<li>Họ tên khách hàng: <b>" + hoTen + "</b></li>";
                ketQua += "<li>Ngày sinh: <b>" + ngaySinh + "</b></li>";
                ketQua += "<li>Giới tính: <b>" + gioiTinh + "</b></li>";
                ketQua += "<li>Email: <b>" + email + "</b></li>";
                ketQua += "<li>Thu nhập: <b>" + thuNhap + "</b></li>";
                ketQua += "</ul>";
                ketQua += "</div>";
                lblKetQua.Text = ketQua;
            }
        }
    }
