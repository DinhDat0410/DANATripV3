using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace DANATrip
{
    public partial class AdminPlace : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // TODO: kiểm tra quyền admin, nếu không phải thì redirect

            if (!IsPostBack)
            {
                LoadPlaces();
            }
        }

        void LoadPlaces(string keyword = "")
        {
            DataTable dt = new DataTable();

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = @"
                    SELECT MaDiaDiem,
                           TenDiaDiem,
                           LEFT(ISNULL(NoiDung, ''), 80) + CASE WHEN LEN(ISNULL(NoiDung,'')) > 80 THEN '.. .' ELSE '' END AS MoTaNgan,
                           ISNULL(TrangThai, N'Hoạt động') AS TrangThai,
                           ISNULL(HienThi, 1) AS HienThi
                    FROM DiaDiem";

                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    cmd.CommandText += " WHERE TenDiaDiem LIKE @kw";
                    cmd.Parameters.AddWithValue("@kw", "%" + keyword + "%");
                }

                cmd.CommandText += " ORDER BY TenDiaDiem ASC";

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            rptPlaces.DataSource = dt;
            rptPlaces.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPlaces(txtSearch.Text.Trim());
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminPlaceEdit.aspx");
        }

        protected void rptPlaces_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string maDiaDiem = e.CommandArgument.ToString();

            if (e.CommandName == "Edit")
            {
                Response.Redirect("AdminPlaceEdit.aspx?id=" + maDiaDiem);
            }
            else if (e.CommandName == "Del")
            {
                // Kiểm tra xem địa điểm có đang được sử dụng trong Tour không
                DataTable dtTours = GetRelatedTours(maDiaDiem);

                if (dtTours.Rows.Count > 0)
                {
                    // Có Tour liên quan → Hiển thị panel xác nhận
                    ShowConfirmDeletePanel(maDiaDiem, dtTours);
                }
                else
                {
                    // Không có Tour liên quan → Xóa trực tiếp
                    DeleteDiaDiem(maDiaDiem, false);
                }
            }
        }

        // Lấy danh sách Tour liên quan đến địa điểm
        DataTable GetRelatedTours(string maDiaDiem)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = "SELECT MaTour, TenTour FROM Tour WHERE MaDiaDiem = @id";
                cmd.Parameters.AddWithValue("@id", maDiaDiem);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
            return dt;
        }

        // Lấy tên địa điểm
        string GetTenDiaDiem(string maDiaDiem)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = "SELECT TenDiaDiem FROM DiaDiem WHERE MaDiaDiem = @id";
                cmd.Parameters.AddWithValue("@id", maDiaDiem);
                conn.Open();
                object result = cmd.ExecuteScalar();
                return result?.ToString() ?? "";
            }
        }

        // Hiển thị panel xác nhận xóa
        void ShowConfirmDeletePanel(string maDiaDiem, DataTable dtTours)
        {
            hfMaDiaDiemXoa.Value = maDiaDiem;
            lblTenDiaDiemXoa.Text = GetTenDiaDiem(maDiaDiem);

            // Tạo danh sách Tour
            StringBuilder sb = new StringBuilder();
            sb.Append("<ul>");
            foreach (DataRow row in dtTours.Rows)
            {
                sb.AppendFormat("<li><strong>{0}</strong> - {1}</li>",
                    row["MaTour"], row["TenTour"]);
            }
            sb.Append("</ul>");
            lblDanhSachTour.Text = sb.ToString();

            pnlConfirmDelete.Visible = true;
        }

        // Xác nhận xóa
        protected void btnConfirmDelete_Click(object sender, EventArgs e)
        {
            string maDiaDiem = hfMaDiaDiemXoa.Value;

            if (!string.IsNullOrEmpty(maDiaDiem))
            {
                DeleteDiaDiem(maDiaDiem, true); // true = xóa cả Tour liên quan
            }

            pnlConfirmDelete.Visible = false;
            LoadPlaces(txtSearch.Text.Trim());
        }

        // Hủy xóa
        protected void btnCancelDelete_Click(object sender, EventArgs e)
        {
            pnlConfirmDelete.Visible = false;
            hfMaDiaDiemXoa.Value = "";
        }

        // Xóa địa điểm (và Tour liên quan nếu cần)
        // Xóa địa điểm (và Tour liên quan nếu cần)
        void DeleteDiaDiem(string maDiaDiem, bool deleteRelatedTours)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = conn.CreateCommand())
                {
                    conn.Open();
                    SqlTransaction tran = conn.BeginTransaction();
                    cmd.Transaction = tran;

                    try
                    {
                        if (deleteRelatedTours)
                        {
                            string[] tourChildTables = new string[]
                            {
                        "Booking",
                        "TourTagMapping",
                        "TourImages",
                        "TourHighlights",
                        "TourSchedule",
                        "TourIncludes",
                        "DanhGia",
                            };

                            foreach (string table in tourChildTables)
                            {
                                cmd.CommandText = $@"
                            DELETE FROM {table} 
                            WHERE MaTour IN (SELECT MaTour FROM Tour WHERE MaDiaDiem = @id)";
                                cmd.Parameters.Clear();
                                cmd.Parameters.AddWithValue("@id", maDiaDiem);

                                try { cmd.ExecuteNonQuery(); }
                                catch { /* Bỏ qua nếu bảng không tồn tại */ }
                            }

                            // Xóa các Tour liên quan
                            cmd.CommandText = "DELETE FROM Tour WHERE MaDiaDiem = @id";
                            cmd.Parameters.Clear();
                            cmd.Parameters.AddWithValue("@id", maDiaDiem);
                            cmd.ExecuteNonQuery();
                        }

                        // Xóa các bảng con của DiaDiem (nếu có)
                        string[] placeChildTables = new string[]
                        {
                    "DiaDiem360",
                    "DiaDiem_DiemThamQuan",
                    "DiaDiem_HinhAnh",
                    "DiaDiem_ThongTin"
                        };

                        foreach (string table in placeChildTables)
                        {
                            cmd.CommandText = $"DELETE FROM {table} WHERE MaDiaDiem = @id";
                            cmd.Parameters.Clear();
                            cmd.Parameters.AddWithValue("@id", maDiaDiem);

                            try { cmd.ExecuteNonQuery(); }
                            catch { /* Bỏ qua nếu bảng không tồn tại */ }
                        }

                        // Xóa địa điểm
                        cmd.CommandText = "DELETE FROM DiaDiem WHERE MaDiaDiem = @id";
                        cmd.Parameters.Clear();
                        cmd.Parameters.AddWithValue("@id", maDiaDiem);
                        cmd.ExecuteNonQuery();

                        tran.Commit();

                        if (deleteRelatedTours)
                        {
                            lblMsg.Text = "Đã xóa địa điểm, tất cả Tour và Booking liên quan thành công. ";
                        }
                        else
                        {
                            lblMsg.Text = "Xóa địa điểm thành công.";
                        }
                        lblMsg.CssClass = "msg success";
                    }
                    catch (Exception ex)
                    {
                        tran.Rollback();
                        lblMsg.Text = "Lỗi khi xóa: " + ex.Message;
                        lblMsg.CssClass = "msg error";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Lỗi kết nối database: " + ex.Message;
                lblMsg.CssClass = "msg error";
            }

            LoadPlaces(txtSearch.Text.Trim());
        }
        protected void chkHienThi_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;
            RepeaterItem item = (RepeaterItem)chk.NamingContainer;
            HiddenField hf = (HiddenField)item.FindControl("hfMaDiaDiem");

            string maDiaDiem = hf.Value;
            bool hienThi = chk.Checked;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = "UPDATE DiaDiem SET HienThi = @ht WHERE MaDiaDiem = @id";
                cmd.Parameters.AddWithValue("@ht", hienThi);
                cmd.Parameters.AddWithValue("@id", maDiaDiem);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}