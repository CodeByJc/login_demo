using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace login_demo
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs2"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            string query = "insert into users (firstname,lastname,email,username,password) values (@firstname'@lastname,@email,@username,@password)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@firstname", FirstNameTextBox.Text);
            cmd.Parameters.AddWithValue("@lastname", LastNameTextBox.Text);
            cmd.Parameters.AddWithValue("@email", EmailTextBox.Text);
            cmd.Parameters.AddWithValue("@username", UserNameTextBox.Text);
            cmd.Parameters.AddWithValue("@password", PasswordTextBox.Text);

            con.Open();
            int a = cmd.ExecuteNonQuery();
            if (a > 0)
            {
                ClientScript.RegisterStartupScript(typeof(Page), "script", "alert('Signup Successfull.. Username is: " + UserNameTextBox.Text + " and Password is: " + PasswordTextBox.Text + "');", true);
                ClearControls();
            }
            else
            {
                ClientScript.RegisterStartupScript(this.GetType(), "scripts", "<script>alert('Signup Failed..')</script>");
            }
            con.Close();
        }
        void ClearControls()
        {
            FirstNameTextBox.Text = LastNameTextBox.Text = EmailTextBox.Text = UserNameTextBox.Text = PasswordTextBox.Text = ConfirmPasswordTextBox.Text = "";
        }
    }
}