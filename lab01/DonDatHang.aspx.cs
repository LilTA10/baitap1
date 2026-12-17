using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class DonDatHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            int soLuong;
            if (!int.TryParse(txtSoLuong.Text.Trim(), out soLuong) || soLuong <= 0)
            {
                return;
            }

            string tenBanh = ddlBanh.SelectedItem.Text;
            string hienThi = tenBanh + " (" + soLuong + ")";
            string giaTri = tenBanh + "|" + soLuong;

            foreach (ListItem item in lstDanhSachDat.Items)
            {
                string[] parts = item.Value.Split('|');
                if (parts.Length == 2 && parts[0] == tenBanh)
                {
                    int slMoi = int.Parse(parts[1]) + soLuong;
                    item.Value = tenBanh + "|" + slMoi;
                    item.Text = tenBanh + " (" + slMoi + ")";
                    txtSoLuong.Text = "";
                    return;
                }
            }

            lstDanhSachDat.Items.Add(new ListItem(hienThi, giaTri));
            txtSoLuong.Text = "";
        }

        protected void btnXoa_Click(object sender, EventArgs e)
        {
            for (int i = lstDanhSachDat.Items.Count - 1; i >= 0; i--)
            {
                if (lstDanhSachDat.Items[i].Selected)
                {
                    lstDanhSachDat.Items.RemoveAt(i);
                }
            }
        }

        protected void btnInDon_Click(object sender, EventArgs e)
        {
            string khachHang = txtKhachHang.Text.Trim();
            string diaChi = txtDiaChi.Text.Trim();
            string maSoThue = txtMaSoThue.Text.Trim();

            string ketQua = "<div class='hoa-don-box'>";
            ketQua += "<div class='hoa-don-title'>HÓA ĐƠN ĐẶT HÀNG</div>";
            ketQua += "<div class='hoa-don-info'>";
            ketQua += "<div>Khách hàng: <b>" + khachHang + "</b></div>";
            ketQua += "<div>Địa chỉ: <b>" + diaChi + "</b></div>";
            ketQua += "<div>Mã số thuế: <b>" + maSoThue + "</b></div>";
            ketQua += "</div>";
            ketQua += "<div class='hoa-don-info' style='margin-bottom:6px;'>Đặt các loại bánh sau:</div>";
            ketQua += "<table class='tbl-hoadon'>";

            foreach (ListItem item in lstDanhSachDat.Items)
            {
                string[] parts = item.Value.Split('|');
                string tenBanh = parts.Length > 0 ? parts[0] : item.Text;
                string slHienThi = item.Text;

                int sl;
                if (parts.Length == 2 && int.TryParse(parts[1], out sl))
                {
                    slHienThi = sl.ToString("#,##0");
                }

                ketQua += "<tr>";
                ketQua += "<td>" + tenBanh + "</td>";
                ketQua += "<td class='col-sl'>" + slHienThi + "</td>";
                ketQua += "</tr>";
            }

            ketQua += "</table>";
            ketQua += "</div>";

            lblHoaDon.Text = ketQua;
            lblHoaDon.Visible = true;
        }
    }
}