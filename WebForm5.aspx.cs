using System;
using System.Collections.Generic;
using System.Configuration;  // 若連線字串在 Web.config 中
using System.Data;
using System.Data.SqlClient; // 必須引用此命名空間
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace WebApplication5
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void Button1_Click1(object sender, EventArgs e)
        {
            
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            int customerId;
            float amount;
            if (!int.TryParse(txtCustomerId.Text, out customerId))
            {
                lblMessage.Text = "請輸入有效的客戶 ID";
                return;
            }
            if (!float.TryParse(TextBox1.Text, out amount))
            {
                TextBox1.Text = "請輸入有效金額";
                return;
            }

        

            string connString = "Data Source=LAPTOP-SJQG0KHI\\SQLEXPRESS01;Initial Catalog=Chinook;Integrated Security=True";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                using (SqlCommand cmd = new SqlCommand("sp_CreateInvoice", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    // 只需傳入 CustomerId，日期由 SQL 自己產生
                    cmd.Parameters.AddWithValue("@CustomerId", customerId);
                    cmd.Parameters.AddWithValue("@Total", amount);

                    try
                    {
                        conn.Open();
                        object newId = cmd.ExecuteScalar();
                        lblMessage.Text = $"成功！新發票單號為：{newId} (日期已自動設定為現在時間)";
                        GridView1.DataBind();
                    }
                    catch (SqlException ex)
                    {
                        lblMessage.Text = "錯誤：" + ex.Message;
                    }
                }
            }
        }
    }
}