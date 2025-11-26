SELECT
    ctdh.id_don_hang,
    s.ten_sach,
    ctdh.so_luong,
    s.gia_ban
FROM ChiTietDonHang ctdh
INNER JOIN Sach s
    ON ctdh.id_sach = s.id_sach;
SELECT
    ctdh.id_don_hang,
    s.ten_sach,
    ctdh.so_luong,
    s.gia_ban,
    (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s
    ON ctdh.id_sach = s.id_sach;
SELECT
    ctdh.id_don_hang,
    s.ten_sach,
    ctdh.so_luong,
    s.gia_ban,
    (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s
    ON ctdh.id_sach = s.id_sach
ORDER BY doanh_thu_dong DESC;
