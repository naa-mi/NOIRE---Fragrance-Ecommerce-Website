using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace Project1
{
    public partial class AddtoCart : System.Web.UI.Page
    {
        DBConnection con = new DBConnection();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bindata();
            }
        }
        public void bindata()
        {
            string s = "select cart.cart_id, product_table.prod_img, product_table.prod_name, cart.quantity, cart.price, cart.subtotal from product_table INNER JOIN cart ON product_table.prod_id = cart.prod_id where cart.user_id=" + Session["user_id"] + " and cart.status=1";
            DataSet ds = con.fn_adapter(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            int total = 0;

            for (int i = 0; i < GridView1.Rows.Count; i++)
            {
                total = total + Convert.ToInt32(ds.Tables[0].Rows[i]["subtotal"]);
            }

            lblsubtotal.Text = "₹ " + total.ToString("0.00");
            lbltotal.Text = "₹ " + total.ToString("0.00");
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string del = "delete from cart where cart_id=" + getid + "";
            int j = con.fn_nonquery(del);
            bindata();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            bindata();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox textquant = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];
            string up = "update cart set quantity='" + textquant.Text + "', subtotal=price*" + textquant.Text + " where cart_id=" + getid + "";
            int j = con.fn_nonquery(up);
            GridView1.EditIndex = -1;
            bindata();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            bindata();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Panel2.Visible = true;


        }

        protected void Button2_Click(object sender, EventArgs e)
        {
           
            Session["name"] = TextBox1.Text;
            Session["address"] = TextBox3.Text;
            Session["phone"] = TextBox2.Text;

            string userid = Session["user_id"].ToString();

            string tot = "select sum(subtotal) from cart where user_id=" + userid + " and status=1";
            string tota = con.fn_scalar(tot);
            int total = Convert.ToInt32(tota);

            string ik = "insert into order_table values(" + userid + ",'ordered',GETDATE()," + total + ")";
            int ike = con.fn_nonquery(ik);

            string orid = "select max(order_id) from order_table where user_id=" + userid;
            string ordid = con.fn_scalar(orid);
            int orderid = Convert.ToInt32(ordid);

            Session["lastid"] = orderid;

            string pro = "select prod_id from cart where user_id=" + userid + " and status=1";
            SqlDataReader dr = con.fn_reader(pro);

            List<int> pdlist = new List<int>();

            while (dr.Read())
            {
                pdlist.Add(Convert.ToInt32(dr["prod_id"]));
            }
            dr.Close();

            foreach (int pdt in pdlist)
            {
                string pd = "select quantity,price,subtotal from cart where prod_id=" + pdt + " and user_id=" + userid + " and status=1";

                int qty = 0;
                int subtotal = 0;
                int price = 0;

                SqlDataReader ds = con.fn_reader(pd);

                while (ds.Read())
                {
                    qty = Convert.ToInt32(ds["quantity"]);
                    price = Convert.ToInt32(ds["price"]);
                    subtotal = Convert.ToInt32(ds["subtotal"]);
                }
                ds.Close();

                string oi = "insert into order_details (order_id,prod_id,quantity,price,subtotal) values(" + orderid + "," + pdt + "," + qty + "," + price + "," + subtotal + ")";
                int pl = con.fn_nonquery(oi);

                string up = "update cart set status=0 where prod_id=" + pdt + " and user_id=" + userid + " and status=1";
                int upid = con.fn_nonquery(up);
            }

            string inse = "insert into bill_table values(" + userid + "," + orderid + ",GETDATE())";
            int billins = con.fn_nonquery(inse);

            if (billins > 0)
            {
                Response.Redirect("Bill.aspx");
            }
        }
    }
}
    