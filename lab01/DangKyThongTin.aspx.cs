using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class DangKyThongTin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGui_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoten.Text;
            string ngaySinh = DateTime.Parse(txtNgaySinh.Text).ToString("dd/MM/yyyy");
            string gioiTinh = rdNam.Checked ? "Nam" : "Nữ";
            string trinhDo = ddlTrinhDo.SelectedIndex == 0 ? "" : ddlTrinhDo.SelectedItem.Text;
            string ngheNghiep = lstNgheNghiep.SelectedIndex >= 0 ? lstNgheNghiep.SelectedItem.Text : "";
            List<string> dsSoThich = new List<string>();
            foreach (ListItem item in chkSoThich.Items)
            {
                if (item.Selected)
                {
                    dsSoThich.Add(item.Text);
                }    
            }
            string soThich = string.Join(",", dsSoThich);
            string ketQua = "<ul>";
            ketQua += "<li>Họ tên: <b>" + hoTen + "</b></li>";
            ketQua += "<li>Ngày sinh: <b>" + ngaySinh + "</b></li>";
            ketQua += "<li>Giới tính: <b>" + gioiTinh + "</b></li>";
            ketQua += "<li>Trình độ: <b>" + trinhDo + "</b></li>";
            ketQua += "<li>Nghề nghiệp: <b>" + ngheNghiep + "</b></li>";

            if (FHinh.HasFile)
            {
                string tenFile = FHinh.FileName;
                string duongDan = Server.MapPath("~/Uploads/" + tenFile);

                FHinh.SaveAs(duongDan);
                ketQua += string.Format("<li>Ảnh: <img src='/Uploads/{0}' </li>", tenFile);
            }
            ketQua += "<li>Sở thích: <b>" + soThich + "</b></li>";
            ketQua += "</ul>";
            lblThongTin.Text = ketQua;
        }

        protected void btnLamLai_Click(object sender, EventArgs e)
        {
            lblThongTin.Text = "";
            txtHoten.Text = "";
            txtNgaySinh.Text = "";
            rdNam.Checked = true;
            ddlTrinhDo.SelectedIndex = -1;
            lstNgheNghiep.SelectedIndex = -1;
            chkSoThich.SelectedIndex = -1;
        }

        protected void ddlTrinhDo_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}