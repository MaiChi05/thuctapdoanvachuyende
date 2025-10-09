using System.Diagnostics;
using doan.Models;
using Microsoft.EntityFrameworkCore;    
using Microsoft.AspNetCore.Mvc;

namespace doan.Controllers
{
    public class HomeController : Controller
    {
        private readonly ILogger<HomeController> _logger;
        private readonly ShopDoDungNhaBep2Context _context; // DbContext

        public HomeController(ILogger<HomeController> logger, ShopDoDungNhaBep2Context context)
        {
           
            _context = context;
        }

        public IActionResult Index()
        {
            // Lấy danh sách sản phẩm kèm thông tin danh mục
            var sanPhams = _context.SanPhams
                            .Include(s => s.MaDanhMucNavigation)
                            .ToList();

            return View(sanPhams); // gửi sang View
        }

        public IActionResult Privacy()
        {
            return View();
        }

        [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
        public IActionResult Error()
        {
            return View(new ErrorViewModel
            {
                RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier
            });
        }
    }
}