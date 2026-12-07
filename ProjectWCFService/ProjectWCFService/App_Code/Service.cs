using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"server=DESKTOP-5OOVPKT\SQLEXPRESS;database=Project1;integrated security=true");
	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}
	public int GetBalance(string acntno)
    {
		string str = "select balance from account_table where acnt_no='" + acntno + "'";
		SqlCommand cmd = new SqlCommand(str, con);
		con.Open();
		SqlDataReader dr = cmd.ExecuteReader();
		int bal = 0;
        while (dr.Read())
        {
			bal =Convert.ToInt32(dr["balance"]);

		}
		con.Close();
		return bal;
    }

	public void UpdateBalance(string acntno,int amnt)
    {
		string s="select balance from account_table where acnt_no='"+acntno+"'";
		SqlCommand cmd = new SqlCommand(s, con);
		con.Open();
		string sid = cmd.ExecuteScalar().ToString();
		con.Close();
		int bal = Convert.ToInt32(sid);
		if (bal >= amnt)
		{
			bal = bal - amnt;

			string up = "update account_table set balance="+bal+" where acnt_no='" + acntno + "'";
			SqlCommand cmd1 = new SqlCommand(up, con);
			con.Open();
			int uid = cmd1.ExecuteNonQuery();
			con.Close();
		}
    }
	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}
