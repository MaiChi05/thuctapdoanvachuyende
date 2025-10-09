using System;
using System.Collections.Generic;

namespace doan.Models;

public partial class SanPham
{
    public int MaSanPham { get; set; }

    public string TenSanPham { get; set; } = null!;

    public decimal Gia { get; set; }

    public int? SoLuong { get; set; }

    public int? MaDanhMuc { get; set; }

    public int? MaNguoiBan { get; set; }

    public string? HinhAnh { get; set; }

    public string? MoTa { get; set; }

    public DateTime? NgayTao { get; set; }

    public virtual ICollection<ChiTietDonHang> ChiTietDonHangs { get; set; } = new List<ChiTietDonHang>();

    public virtual ICollection<DanhGium> DanhGia { get; set; } = new List<DanhGium>();

    public virtual DanhMuc? MaDanhMucNavigation { get; set; }

    public virtual NguoiDung? MaNguoiBanNavigation { get; set; }

    public virtual ICollection<SanPhamKhuyenMai> SanPhamKhuyenMais { get; set; } = new List<SanPhamKhuyenMai>();
}
