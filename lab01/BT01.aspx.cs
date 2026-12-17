using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lab01
{
    public partial class BT01 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCong_Click(object sender, EventArgs e)
        {
            double a = Double.Parse(txtNhapSo1.Text);
            double b = Double.Parse(txtNhapSo2.Text);

            txtKetQua.Text = (a + b).ToString();
        }

        protected void btnTru_Click(object sender, EventArgs e)
        {
            double a = Double.Parse(txtNhapSo1.Text);
            double b = Double.Parse(txtNhapSo2.Text);

            txtKetQua.Text = (a - b).ToString();
        }

        protected void btnNhan_Click(object sender, EventArgs e)
        {
            double a = Double.Parse(txtNhapSo1.Text);
            double b = Double.Parse(txtNhapSo2.Text);

            txtKetQua.Text = (a * b).ToString();
        }

        protected void btnChia_Click(object sender, EventArgs e)
        {
            double a = Double.Parse(txtNhapSo1.Text);
            double b = Double.Parse(txtNhapSo2.Text);

            txtKetQua.Text = (a / b).ToString();
        }
    }
}