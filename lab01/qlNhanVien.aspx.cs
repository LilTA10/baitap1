using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class qlNhanVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            try
            {
                dsNhanVien.InsertParameters["MaNV"].DefaultValue = txtMaNV.Text;
                dsNhanVien.InsertParameters["HoTen"].DefaultValue = txtHoTen.Text;
                dsNhanVien.InsertParameters["NgaySinh"].DefaultValue = txtNgaySinh.Text;
                dsNhanVien.InsertParameters["GioiTinh"].DefaultValue = rdGioiTinh.SelectedValue;
                dsNhanVien.InsertParameters["DiaChi"].DefaultValue = txtDiaChi.Text;
                dsNhanVien.InsertParameters["DienThoai"].DefaultValue = txtDienThoai.Text;
                dsNhanVien.InsertParameters["Email"].DefaultValue = txtEmail.Text;
                dsNhanVien.InsertParameters["MaPhong"].DefaultValue = dlPhong.SelectedValue;
                if(dsNhanVien.Insert() > 0)
                {
                    Response.Write("<script> alert('Thêm nhân viên thành công') </script>");
                }    
                else
                {
                    Response.Write("<script> alert('Thêm nhân viên thất bại') </script>");
                }    
            } catch
            {
                Response.Write("<script> alert('Trùng mã nhân viên') </script>");
            }
        }

        protected void btnLamMoi_Click(object sender, EventArgs e)
        {
            txtMaNV.Text = string.Empty;
            txtHoTen.Text = string.Empty;
            txtNgaySinh.Text = string.Empty;
            txtDiaChi.Text = string.Empty;
            txtDienThoai.Text = string.Empty;
            txtEmail.Text = string.Empty;

            if (rdGioiTinh.Items.Count > 0)
            {
                rdGioiTinh.SelectedIndex = 0;
            }

            if (dlPhong.Items.Count > 0)
            {
                dlPhong.SelectedIndex = 0;
            }

            lblThongBao.Text = string.Empty;
            txtMaNV.Focus();
     }
    }
}