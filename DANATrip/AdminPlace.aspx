<%@ Page Title="Quản lý Địa điểm" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="AdminPlace. aspx.cs" Inherits="DANATrip.AdminPlace" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="Styles/admin-place.css" />

    <div class="admin-page container">
        <h1 class="page-title">Quản lý Địa điểm</h1>
        <p class="page-subtitle">Thêm, sửa, ẩn/hiện các địa điểm du lịch Đà Nẵng. </p>

        <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

        <!-- PANEL XÁC NHẬN XÓA -->
        <asp:Panel ID="pnlConfirmDelete" runat="server" Visible="false" CssClass="confirm-panel">
            <div class="confirm-box">
                <h3>⚠️ Cảnh báo</h3>
                <p>
                    Địa điểm <strong><asp:Label ID="lblTenDiaDiemXoa" runat="server" /></strong> 
                    đang được sử dụng bởi các Tour sau:
                </p>
                <asp:Label ID="lblDanhSachTour" runat="server" CssClass="tour-list" />
                <p class="confirm-warning">
                    Nếu xóa địa điểm này, <strong>tất cả các Tour liên quan cũng sẽ bị xóa</strong>.  
                    Bạn có chắc chắn muốn tiếp tục? 
                </p>
                <asp:HiddenField ID="hfMaDiaDiemXoa" runat="server" />
                <div class="confirm-buttons">
                    <asp:Button ID="btnConfirmDelete" runat="server" Text="Xác nhận xóa" 
                        CssClass="btn btn-danger" OnClick="btnConfirmDelete_Click" />
                    <asp:Button ID="btnCancelDelete" runat="server" Text="Hủy" 
                        CssClass="btn" OnClick="btnCancelDelete_Click" CausesValidation="false" />
                </div>
            </div>
        </asp:Panel>

        <!-- Toolbar -->
        <div class="toolbar">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box" placeholder="Tìm theo tên địa điểm..." />
            <asp:Button ID="btnSearch" runat="server" Text="Lọc" CssClass="btn" OnClick="btnSearch_Click" />
            <asp:Button ID="btnAdd" runat="server" Text="Thêm địa điểm mới" CssClass="btn btn-primary" OnClick="btnAdd_Click" />
        </div>

        <!-- Danh sách địa điểm -->
        <div class="table">
            <!-- Header -->
            <div class="table-row table-header">
                <div class="col col-check">Hiển thị</div>
                <div class="col col-name">Tên địa điểm</div>
                <div class="col col-short">Mô tả ngắn</div>
                <div class="col col-status">Trạng thái</div>
                <div class="col col-actions">Hành động</div>
            </div>

            <!-- Data rows -->
            <asp:Repeater ID="rptPlaces" runat="server" OnItemCommand="rptPlaces_ItemCommand">
                <ItemTemplate>
                    <div class="table-row">
                        <div class="col col-check">
                            <asp:HiddenField ID="hfMaDiaDiem" runat="server" Value='<%# Eval("MaDiaDiem") %>' />
                            <asp:CheckBox ID="chkHienThi" runat="server" 
                                CssClass="chk-hienthi"
                                Checked='<%# Convert.ToBoolean(Eval("HienThi")) %>' 
                                AutoPostBack="true" 
                                OnCheckedChanged="chkHienThi_CheckedChanged" />
                        </div>
                        <div class="col col-name"><%# Eval("TenDiaDiem") %></div>
                        <div class="col col-short"><%# Eval("MoTaNgan") %></div>
                        <div class="col col-status"><%# Eval("TrangThai") %></div>
                        <div class="col col-actions">
                            <asp:LinkButton ID="lnkEdit" runat="server" 
                                CssClass="action-link"
                                CommandName="Edit" 
                                CommandArgument='<%# Eval("MaDiaDiem") %>'>Chỉnh Sửa</asp:LinkButton>
                            <span class="separator">|</span>
                            <asp:LinkButton ID="lnkDel" runat="server" 
                                CssClass="action-link delete"
                                CommandName="Del" 
                                CommandArgument='<%# Eval("MaDiaDiem") %>'>Xoá</asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>