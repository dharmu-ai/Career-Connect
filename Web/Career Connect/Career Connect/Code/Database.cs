using System.Data;
using System.Data.SqlClient;
using System;
using System.Configuration;

namespace Career_Connect.Code
{
    public class Database
    {
        public static SqlConnection getConnection()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["connectionstring"].ToString();

            SqlConnection con = new SqlConnection(connectionString);
            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }

            return con;
        }

        public static DataTable executeselect(string query)
        {
            SqlConnection con = getConnection();

            SqlCommand command = new SqlCommand(query, con);

            SqlDataAdapter adapter = new SqlDataAdapter();
            adapter.SelectCommand = command;
            DataSet ds = new DataSet();
            adapter.Fill(ds);

            con.Close();

            return ds.Tables[0];
        }

        public static int executeQuery(string query)
        {
            SqlConnection con = getConnection();
            SqlCommand cmd = new SqlCommand(query, con);

            int result = cmd.ExecuteNonQuery();

            con.Close();
            return result;
        }

        public static DataSet getdataset(string query)
        {
            SqlConnection conn = getConnection();

            SqlCommand command = new SqlCommand(query, conn);

            SqlDataAdapter adapter = new SqlDataAdapter();
            adapter.SelectCommand = command;
            DataSet ds = new DataSet();
            adapter.Fill(ds);

            conn.Close();

            return ds;
        }

        public static SqlDataReader getDataReader(string query)
        {
            SqlConnection conn = getConnection();

            SqlCommand command = new SqlCommand(query, conn);

            SqlDataReader dr = command.ExecuteReader(CommandBehavior.CloseConnection);

            return dr;
        }
    }
}
