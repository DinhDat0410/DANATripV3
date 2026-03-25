<%@ Page Title="Quản lý Người dùng" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="AdminUser.aspx.cs" Inherits="DANATrip.AdminUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="Styles/admin-place.css" />

    <div class="admin-page container">
        <h1 class="page-title">Quản lý Tài khoản Người dùng</h1>
        <p class="page-subtitle">Tìm kiếm, quản lý vai trò và trạng thái tài khoản.</p>
        <!-- PANEL XÁC NHẬN XÓA -->
        <asp:Panel ID="pnlConfirmDelete" runat="server" Visible="false" CssClass="confirm-panel">
            <div class="confirm-box">
                <h3>⚠️ Cảnh báo</h3>
                <p>
                    Người dùng <strong><asp:Label ID="lblTenNguoiDungXoa" runat="server" /></strong> 
                    đang có dữ liệu liên quan: 
                </p>
                <asp:Label ID="lblDanhSachLienQuan" runat="server" CssClass="tour-list" />
                <p class="confirm-warning">
                    Nếu xóa người dùng này, <strong>tất cả Booking, đánh giá và dữ liệu liên quan cũng sẽ bị xóa</strong>.  
                    Bạn có chắc chắn muốn tiếp tục? 
                </p>
                <asp:HiddenField ID="hfMaNguoiDungXoa" runat="server" />
                <div class="confirm-buttons">
                    <asp:Button ID="btnConfirmDelete" runat="server" Text="Xác nhận xóa tất cả" 
                        CssClass="btn btn-danger" OnClick="btnConfirmDelete_Click" />
                    <asp:Button ID="btnCancelDelete" runat="server" Text="Hủy" 
                        CssClass="btn" OnClick="btnCancelDelete_Click" CausesValidation="false" />
                </div>
            </div>
        </asp:Panel>
        <div class="toolbar">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box" placeholder="Tìm theo tên hoặc email..." />
            <asp:Button ID="btnSearch" runat="server" Text="Lọc" CssClass="btn btn-filter" OnClick="btnSearch_Click" />
            <asp:Button ID="btnAdd" runat="server" Text="Thêm người dùng mới" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
        </div>

        <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
            <HeaderTemplate>
                <div class="table">
                    <div class="table-row table-header">
                        <div class="col col-check">Kích hoạt</div>
                        <div class="col col-name">Tên người dùng</div>
                        <div class="col col-short">Email</div>
                        <div class="col col-status">Vai trò</div>
                        <div class="col col-status">Trạng thái</div>
                        <div class="col col-actions">Hành động</div>
                    </div>
            </HeaderTemplate>

            <ItemTemplate>
                <div class="table-row">
                    <div class="col col-check">
                        <asp:CheckBox ID="chkHienThi" runat="server"
                            Checked='<%# Convert.ToBoolean(Eval("HienThi")) %>'
                            AutoPostBack="true"
                            OnCheckedChanged="chkHienThi_CheckedChanged" />
                        <asp:HiddenField ID="hfMaNguoiDung" runat="server" Value='<%# Eval("MaNguoiDung") %>' />
                    </div>
                    <div class="col col-name">
                        <%# Eval("HoTen") %>
                    </div>
                    <div class="col col-short">
                        <%# Eval("Email") %>
                    </div>
                    <div class="col col-status">
                        <%# Eval("VaiTro") %>
                    </div>
                    <div class="col col-status">
                        <%# Eval("TrangThai") %>
                    </div>
                    <div class="col col-actions">
                        <asp:LinkButton ID="lnkEdit" runat="server"
                            CommandName="Edit"
                            CommandArgument='<%# Eval("MaNguoiDung") %>'
                            CssClass="action-link">edit</asp:LinkButton>
                        &nbsp;|&nbsp;
                        <asp:LinkButton ID="lnkDelete" runat="server"
                            CommandName="Delete"
                            CommandArgument='<%# Eval("MaNguoiDung") %>'
                            CssClass="action-link delete"
                            OnClientClick="return confirm('Xóa tài khoản người dùng này?');">
                            delete
                        </asp:LinkButton>
                    </div>
                </div>
            </ItemTemplate>

            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Content>