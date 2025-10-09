using System;
using System.Collections.Generic;

namespace doan.Models;

public partial class SanPhamKhuyenMai
{
    public int MaSpkm { get; set; }

    public int MaSanPham { get; set; }

    public int MaKhuyenMai { get; set; }

    public DateTime? NgayApDung { get; set; }

    public virtual KhuyenMai MaKhuyenMaiNavigation { get; set; } = null!;

    public virtual SanPham MaSanPhamNavigation { get; set; } = null!;
}
