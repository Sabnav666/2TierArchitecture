using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TwoTierArchitecture1
{
    public partial class ViewRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            grid();
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            int r_id = Convert.ToInt32((sender as LinkButton).CommandArgument);
            string query = "select * from Registration where reg_id='" + r_id + "'";
            DBoperation db = new DBoperation();
            DataTable dt = db.exetable(query);

            if(dt.Rows.Count > 0)
            {
                TextBox1.Text = dt.Rows[0][0].ToString();
                TextBox2.Text = dt.Rows[0][1].ToString();
                TextBox3.Text = dt.Rows[0][2].ToString();
                TextBox4.Text = dt.Rows[0][3].ToString();
                TextBox5.Text = dt.Rows[0][4].ToString();

            }
        }

        public void grid()
        {
            string query = "select * from Registration";
            DBoperation db = new DBoperation();
            DataTable dt = db.exetable(query);

            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = "update Registration set name = '" + TextBox2.Text + "', age = '" + TextBox3.Text + "' , email = '" + TextBox4.Text + "', password = '" + TextBox5.Text + "' where reg_id = '" + TextBox1.Text + "'";
            DBoperation db = new DBoperation();
            db.exenonquery(query);
        }

        protected void LinkButton3_Click(object sender, EventArgs e)
        {

        }
    }
}