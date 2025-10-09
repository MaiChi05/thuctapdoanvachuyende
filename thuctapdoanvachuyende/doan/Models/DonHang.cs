using System;
using System.Collections.Generic;

namespace doan.Models;

public partial class DonHang
{
    public int MaDonHang { get; set; }

    public int MaKhachHang { get; set; }

    public DateTime? NgayDat { get; set; }

    public string? TrangThai { get; set; }

    public decimal? TongTien { get; set; }

    public string? DiaChiGiaoHang { get; set; }

    public virtual ICollection<ChiTietDonHang> ChiTietDonHangs { get; set; } = new List<ChiTietDonHang>();

    public virtual NguoiDung MaKhachHangNavigation { get; set; } = null!;
}
