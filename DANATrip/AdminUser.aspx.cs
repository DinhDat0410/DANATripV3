using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;

namespace DANATrip
{
    public partial class AdminUser : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MyDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // TODO: Kiểm tra quyền admin (chỉ admin mới vào được)
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        void LoadUsers(string keyword = "")
        {
            DataTable dt = new DataTable();

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = @"
                    SELECT MaNguoiDung, HoTen, Email, VaiTro,
                           ISNULL(TrangThai, N'Hoạt động') AS TrangThai,
                           ISNULL(HienThi, 1) AS HienThi
                    FROM NguoiDung";

                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    cmd.CommandText += " WHERE HoTen LIKE @kw OR Email LIKE @kw";
                    cmd.Parameters.AddWithValue("@kw", "%" + keyword + "%");
                }

                cmd.CommandText += " ORDER BY NgayTao DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            rptUsers.DataSource = dt;
            rptUsers.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadUsers(txtSearch.Text.Trim());
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminUserEdit.aspx");
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string maNguoiDung = e.CommandArgument.ToString();

            if (e.CommandName == "Edit")
            {
                Response.Redirect("AdminUserEdit.aspx?id=" + maNguoiDung);
            }
            else if (e.CommandName == "Delete")
            {
                // Kiểm tra xem người dùng có dữ liệu liên quan không
                int soBooking = GetCount("Booking", "MaNguoiDung", maNguoiDung);
                int soDanhGia = GetCount("DanhGia", "MaNguoiDung", maNguoiDung);
                int soYeuThich = GetCount("YeuThich", "MaNguoiDung", maNguoiDung);

                int tongLienQuan = soBooking + soDanhGia + soYeuThich;

                if (tongLienQuan > 0)
                {
                    // Có dữ liệu liên quan → Hiển thị panel xác nhận
                    ShowConfirmDeletePanel(maNguoiDung, soBooking, soDanhGia, soYeuThich);
                }
                else
                {
                    // Không có dữ liệu liên quan → Xóa trực tiếp
                    DeleteNguoiDung(maNguoiDung, false);
                }
            }
        }

        // Đếm số lượng record trong bảng
        int GetCount(string tableName, string columnName, string value)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                using (SqlCommand cmd = conn.CreateCommand())
                {
                    cmd.CommandText = $"SELECT COUNT(*) FROM {tableName} WHERE {columnName} = @id";
                    cmd.Parameters.AddWithValue("@id", value);
                    conn.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
            catch
            {
                return 0; // Bảng không tồn tại
            }
        }

        // Lấy thông tin người dùng
        string GetTenNguoiDung(string maNguoiDung)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = "SELECT HoTen FROM NguoiDung WHERE MaNguoiDung = @id";
                cmd.Parameters.AddWithValue("@id", maNguoiDung);
                conn.Open();
                object result = cmd.ExecuteScalar();
                return result?.ToString() ?? "";
            }
        }

        // Hiển thị panel xác nhận xóa
        void ShowConfirmDeletePanel(string maNguoiDung, int soBooking, int soDanhGia, int soYeuThich)
        {
            hfMaNguoiDungXoa.Value = maNguoiDung;
            lblTenNguoiDungXoa.Text = GetTenNguoiDung(maNguoiDung);

            // Tạo danh sách dữ liệu liên quan
            StringBuilder sb = new StringBuilder();
            sb.Append("<ul>");

            if (soBooking > 0)
                sb.AppendFormat("<li><strong>{0}</strong> đơn đặt tour (Booking)</li>", soBooking);

            if (soDanhGia > 0)
                sb.AppendFormat("<li><strong>{0}</strong> đánh giá</li>", soDanhGia);

            if (soYeuThich > 0)
                sb.AppendFormat("<li><strong>{0}</strong> mục yêu thích</li>", soYeuThich);

            sb.Append("</ul>");
            lblDanhSachLienQuan.Text = sb.ToString();

            pnlConfirmDelete.Visible = true;
        }

        // Xác nhận xóa
        protected void btnConfirmDelete_Click(object sender, EventArgs e)
        {
            string maNguoiDung = hfMaNguoiDungXoa.Value;

            if (!string.IsNullOrEmpty(maNguoiDung))
            {
                DeleteNguoiDung(maNguoiDung, true);
            }

            pnlConfirmDelete.Visible = false;
            LoadUsers(txtSearch.Text.Trim());
        }

        // Hủy xóa
        protected void btnCancelDelete_Click(object sender, EventArgs e)
        {
            pnlConfirmDelete.Visible = false;
            hfMaNguoiDungXoa.Value = "";
        }

        // Xóa người dùng (và dữ liệu liên quan nếu cần)
        void DeleteNguoiDung(string maNguoiDung, bool deleteRelatedData)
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
                        if (deleteRelatedData)
                        {
                            // Xóa các bảng con của NguoiDung
                            string[] userChildTables = new string[]
                            {
                                "Booking",
                                "DanhGia",
                            };

                            foreach (string table in userChildTables)
                            {
                                cmd.CommandText = $"DELETE FROM {table} WHERE MaNguoiDung = @id";
                                cmd.Parameters.Clear();
                                cmd.Parameters.AddWithValue("@id", maNguoiDung);

                                try { cmd.ExecuteNonQuery(); }
                                catch { /* Bỏ qua nếu bảng không tồn tại */ }
                            }
                        }

                        // Xóa người dùng
                        cmd.CommandText = "DELETE FROM NguoiDung WHERE MaNguoiDung = @id";
                        cmd.Parameters.Clear();
                        cmd.Parameters.AddWithValue("@id", maNguoiDung);
                        cmd.ExecuteNonQuery();

                        tran.Commit();

                        if (deleteRelatedData)
                        {
                            lblMsg.Text = "Đã xóa người dùng và tất cả dữ liệu liên quan thành công. ";
                        }
                        else
                        {
                            lblMsg.Text = "Xóa người dùng thành công. ";
                        }
                        lblMsg.CssClass = "msg success";
                    }
                    catch (Exception ex)
                    {
                        tran.Rollback();
                        lblMsg.Text = "Lỗi khi xóa:  " + ex.Message;
                        lblMsg.CssClass = "msg error";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Lỗi kết nối database: " + ex.Message;
                lblMsg.CssClass = "msg error";
            }

            LoadUsers(txtSearch.Text.Trim());
        }

        protected void chkHienThi_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;
            RepeaterItem item = (RepeaterItem)chk.NamingContainer;
            HiddenField hf = (HiddenField)item.FindControl("hfMaNguoiDung");

            string maNguoiDung = hf.Value;
            bool hienThi = chk.Checked;

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = conn.CreateCommand())
            {
                cmd.CommandText = @"
                    UPDATE NguoiDung
                    SET HienThi = @ht,
                        TrangThai = CASE WHEN @ht = 1 THEN N'Hoạt động' ELSE N'Bị khóa' END
                    WHERE MaNguoiDung = @id";
                cmd.Parameters.AddWithValue("@ht", hienThi);
                cmd.Parameters.AddWithValue("@id", maNguoiDung);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            LoadUsers(txtSearch.Text.Trim());
        }
    }
}