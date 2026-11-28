# Đồ án Phương pháp tính – MATLAB App Designer

Ứng dụng `UngDungPPT.mlapp` gồm 6 tab: Nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân, Giới thiệu nhóm.

## 1. Phân công

| Thành viên | Phụ trách | File `.m` |
|---|---|---|
| Bằng | Giao diện, Tab Nghiệm, Tab Giới thiệu, GitHub | `chiadoi.m`, `lap_don.m`, `newton_raphson.m`, `chuoi2ham.m`, `chuoi2vec.m`, `test_cac_phuong_phap.m` |
| Duy | Tab Nội suy, Tab Đạo hàm | `noisuy_newton.m`, `noisuy_lagrange.m`, `dathuc2str.m`, `daoham_xapxi.m` |
| Đạt | Tab Hồi quy | `hoiquy_tuyentinh.m`, `hoiquy_mu.m`, `hoiquy_mu_e.m`, `hoiquy_logarit.m`, `heso_xacdinh.m` |
| Toàn | Tab Tích phân | `tichphan_hinhthang.m`, `simpson13.m`, `simpson38.m` |

## 2. Quy tắc đặt tên component

Cú pháp: `TenTab_NoiDung` + **hậu tố loại component**.

| Loại component | Hậu tố |
|---|---|
| Edit Field (Text / Numeric) | `Edit` |
| Drop Down | `DropDown` |
| Button | `Button` |
| Text Area | `TextArea` |
| UI Axes | `Axes` |
| Label | `Label` |

Ví dụ: `Nghiem_SaiSoEdit`, `HoiQuy_PhuongPhapDropDown`.

Quy tắc chung:
- Tiền tố là tên tab, viết hoa chữ cái đầu, không dấu, không khoảng trắng.
- Chỉ đổi tên component của tab mình phụ trách. Không đổi tên component của tab khác.
- Callback giữ tên mặc định App Designer sinh ra (ví dụ `Nghiem_TinhButtonPushed`) để không bị lỗi liên kết.
- Các tab (`TabNghiem`, `TabNoiSuy`, `TabHoiQuy`, `TabDaoHam`, `TabTichPhan`, `TabGioiThieu`) giữ nguyên tên.

## 3. Danh sách component theo thành viên

### Bằng – Tab Nghiệm (`TabNghiem`)

| Component | Tên |
|---|---|
| Nhập phương trình | `Nghiem_PhuongTrinhEdit` |
| Nhập khoảng phân ly nghiệm | `Nghiem_KhoangEdit` |
| Nhập sai số cho phép | `Nghiem_SaiSoEdit` |
| Chọn phương pháp (Chia đôi, Lặp, Newton) | `Nghiem_PhuongPhapDropDown` |
| Nút tính | `Nghiem_TinhButton` |
| Kết quả nghiệm | `Nghiem_KetQuaEdit` |
| Số lần lặp | `Nghiem_SoLanLapEdit` |
| Đồ thị hàm số | `Nghiem_Axes` |

### Bằng – Tab Giới thiệu nhóm (`TabGioiThieu`)

| Component | Tên |
|---|---|
| Nội dung giới thiệu | `GioiThieu_NoiDungTextArea` |

### Duy – Tab Nội suy (`TabNoiSuy`)

| Component | Tên |
|---|---|
| Nhập dữ liệu x | `NoiSuy_XEdit` |
| Nhập dữ liệu y | `NoiSuy_YEdit` |
| Chọn phương pháp (Newton, Lagrange) | `NoiSuy_PhuongPhapDropDown` |
| Nút tính | `NoiSuy_TinhButton` |
| Kết quả đa thức nội suy | `NoiSuy_DaThucTextArea` |
| Nhập giá trị cần nội suy | `NoiSuy_GiaTriEdit` |
| Kết quả nội suy | `NoiSuy_KetQuaEdit` |
| Đồ thị | `NoiSuy_Axes` |

### Duy – Tab Đạo hàm (`TabDaoHam`)

| Component | Tên |
|---|---|
| Nhập dữ liệu x | `DaoHam_XEdit` |
| Nhập dữ liệu y | `DaoHam_YEdit` |
| Nhập hàm số | `DaoHam_HamEdit` |
| Nhập bước h | `DaoHam_HEdit` |
| Chọn sai số O(h) / O(h^2) | `DaoHam_SaiSoDropDown` |
| Chọn phương pháp (tiến, lùi, trung tâm) | `DaoHam_PhuongPhapDropDown` |
| Nhập giá trị cần tính đạo hàm | `DaoHam_GiaTriEdit` |
| Nút tính | `DaoHam_TinhButton` |
| Kết quả | `DaoHam_KetQuaEdit` |

### Đạt – Tab Hồi quy (`TabHoiQuy`)

| Component | Tên |
|---|---|
| Nhập dữ liệu x | `HoiQuy_XEdit` |
| Nhập dữ liệu y | `HoiQuy_YEdit` |
| Chọn phương pháp (Tuyến tính, Hàm mũ, Mũ e, Logarit) | `HoiQuy_PhuongPhapDropDown` |
| Nút tính | `HoiQuy_TinhButton` |
| Kết quả phương trình hồi quy | `HoiQuy_PhuongTrinhTextArea` |
| Nhập giá trị cần dự đoán | `HoiQuy_GiaTriEdit` |
| Kết quả dự đoán | `HoiQuy_DuDoanEdit` |
| Đồ thị | `HoiQuy_Axes` |

### Toàn – Tab Tích phân (`TabTichPhan`)

| Component | Tên |
|---|---|
| Nhập dữ liệu x | `TichPhan_XEdit` |
| Nhập dữ liệu y | `TichPhan_YEdit` |
| Nhập hàm số | `TichPhan_HamEdit` |
| Chọn phương pháp (Hình thang, Simpson 1/3, Simpson 3/8) | `TichPhan_PhuongPhapDropDown` |
| Nhập cận tích phân | `TichPhan_CanEdit` |
| Nhập N | `TichPhan_NEdit` |
| Nút tính | `TichPhan_TinhButton` |
| Kết quả | `TichPhan_KetQuaEdit` |

## 4. Quy trình làm việc với Git

File `.mlapp` là file nhị phân, Git không merge được. Vì vậy:

1. **Chỉ Bằng commit file `.mlapp`.** Những người còn lại pull về, mở bằng App Designer để viết và test callback, nhưng **không commit** `UngDungPPT.mlapp`.
2. Mỗi người làm trên branch riêng: `duy`, `dat`, `toan`.
3. Code callback của tab mình được lưu vào `callbacks/<Ten>_callbacks.m` (copy từ App Designer) rồi commit lên branch của mình.
4. Tạo Pull Request vào `main`. Bằng dán callback vào `.mlapp` chính rồi commit.
5. Cần thêm/bớt/đổi tên component: nhắn Bằng, không tự sửa rồi lưu đè `.mlapp`.
6. Mỗi người chỉ sửa file `.m` được giao. Hàm dùng chung (`chuoi2ham.m`, `chuoi2vec.m`) muốn sửa thì báo Bằng.
