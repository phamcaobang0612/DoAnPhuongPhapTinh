# Đồ án Phương pháp tính – MATLAB App Designer

Ứng dụng `UngDungPPT.mlapp` gồm 6 tab: Nghiệm, Nội suy, Hồi quy, Đạo hàm, Tích phân, Giới thiệu nhóm.

> **Giao diện và callback của các nút đã có sẵn trong `UngDungPPT.mlapp`.**
> Mỗi thành viên **chỉ cần viết các file hàm `.m`** được giao, đúng tên file và đúng cú pháp hàm ở mục 4.
> Không ai cần mở hay sửa file `.mlapp`. Vì vậy các phần không ảnh hưởng tới nhau.

- Môn học: Phương pháp tính – Giảng viên hướng dẫn: **Thầy Huỳnh Quốc Thịnh**
- Yêu cầu: MATLAB **R2026a** (file `.mlapp` được lưu bằng R2026a). Khi nộp bài, kèm thêm bản `.m` để chạy được trên MATLAB cũ hơn (xem mục 7).

---

## 1. Giao diện

### Tab Nghiệm
![Tab Nghiệm](docs/images/tab_nghiem.png)

### Tab Nội suy
![Tab Nội suy](docs/images/tab_noisuy.png)

### Tab Hồi quy
![Tab Hồi quy](docs/images/tab_hoiquy.png)

### Tab Đạo hàm
![Tab Đạo hàm](docs/images/tab_daoham.png)

### Tab Tích phân
![Tab Tích phân](docs/images/tab_tichphan.png)

### Tab Giới thiệu nhóm
![Tab Giới thiệu nhóm](docs/images/tab_gioithieu.png)

---

## 2. Phân công

| Thành viên | Phụ trách | Branch | File `.m` phải viết | File test |
|---|---|---|---|---|
| **Bằng** (nhóm trưởng) | Giao diện (`.mlapp`), Tab Nghiệm, Tab Giới thiệu, hàm dùng chung, quản lý GitHub, tổng hợp báo cáo | `bang` | `chuoi2ham.m`, `chuoi2vec.m`, `chiadoi.m`, `lap_don.m`, `newton_raphson.m` | `test_nghiem.m` |
| **Duy** | Tab Nội suy | `duy` | `noisuy_newton.m`, `noisuy_lagrange.m`, `dathuc2str.m` | `test_noisuy.m` |
| **Đạt** | Tab Hồi quy | `dat` | `hoiquy_tuyentinh.m`, `hoiquy_mu.m`, `hoiquy_mu_e.m`, `hoiquy_logarit.m`, `heso_xacdinh.m` | `test_hoiquy.m` |
| **Toàn** | Tab Đạo hàm, Tab Tích phân | `toan` | `daoham_xapxi.m`, `tichphan_hinhthang.m`, `simpson13.m`, `simpson38.m` | `test_daoham_tichphan.m` |

Tất cả file `.m` đặt ở **thư mục gốc** của repo (cùng chỗ với `UngDungPPT.mlapp`) để app gọi được.

**File test:** là script (không phải hàm). Script gọi các hàm của mình với ví dụ **có đáp án biết trước**, in ra kết quả, đáp án và sai số. Kết quả này dùng luôn cho phần "minh họa kết quả, chỉ ra test" trong báo cáo. Ví dụ:

```matlab
% test_noisuy.m
x = [1 2 3]; y = [1 4 9];               % y = x^2
[P, fq] = noisuy_lagrange(x, y, 2.5);
fprintf('Lagrange: P(2.5) = %.6f | dap an = 6.25 | sai so = %.2e\n', fq, abs(fq - 6.25));
```

### Đối chiếu với tiêu chí chấm ứng dụng (70%)

| TT | Tiêu chí | Người làm |
|---|---|---|
| 1–6 | Giao diện 6 tab | Bằng (đã xong) |
| 7–10 | Chia đôi, Lặp, Newton, vẽ hàm số | Bằng |
| 11–14 | Đa thức nội suy Newton, Lagrange + dự đoán giá trị | Duy |
| 15–17 | Hồi quy tuyến tính, hàm mũ, mũ e (+ logarit làm thêm) | Đạt |
| 18–20 | Đạo hàm từ x, y; từ hàm số; đổi tiến / lùi / trung tâm | Toàn |
| 21–24 | Hình thang từ x, y và từ hàm số; Simpson 1/3; Simpson 3/8 | Toàn |
| 25 | Mỗi phương pháp một hàm riêng | Cả nhóm (mỗi phương pháp = 1 file `.m`) |

### Cấu trúc thư mục

```
DoAnPhuongPhapTinh/
├── UngDungPPT.mlapp          # Giao diện + callback (chỉ Bằng sửa)
├── README.md
├── docs/images/              # Ảnh chụp giao diện
├── callbacks/                # (tuỳ chọn) đề xuất sửa callback, xem mục 5.4
│   └── <Ten>_callbacks.m
├── chuoi2ham.m  chuoi2vec.m  chiadoi.m  lap_don.m  newton_raphson.m  test_nghiem.m                     # Bằng
├── noisuy_newton.m  noisuy_lagrange.m  dathuc2str.m  test_noisuy.m                                    # Duy
├── hoiquy_tuyentinh.m  hoiquy_mu.m  hoiquy_mu_e.m  hoiquy_logarit.m  heso_xacdinh.m  test_hoiquy.m    # Đạt
└── daoham_xapxi.m  tichphan_hinhthang.m  simpson13.m  simpson38.m  test_daoham_tichphan.m             # Toàn
```

---

## 3. Quy tắc đặt tên

### 3.1. Tên component

Cú pháp: `TenTab_NoiDung` + **hậu tố loại component**.

| Loại component | Hậu tố | Ví dụ |
|---|---|---|
| Edit Field (Text / Numeric) | `Edit` | `Nghiem_SaiSoEdit` |
| Drop Down | `DropDown` | `HoiQuy_PhuongPhapDropDown` |
| Button | `Button` | `TichPhan_TinhButton` |
| Text Area | `TextArea` | `NoiSuy_DaThucTextArea` |
| UI Axes | `Axes` | `Nghiem_Axes` |
| Label | `Label` | `Nghiem_SaiSoLabel` |

- Tiền tố là tên tab, viết hoa chữ cái đầu, không dấu, không khoảng trắng: `Nghiem`, `NoiSuy`, `HoiQuy`, `DaoHam`, `TichPhan`, `GioiThieu`.
- Label đi kèm một ô thì trùng phần `NoiDung` với ô đó: `Nghiem_SaiSoLabel` đi với `Nghiem_SaiSoEdit`.
- Tên các tab giữ nguyên: `TabNghiem`, `TabNoiSuy`, `TabHoiQuy`, `TabDaoHam`, `TabTichPhan`, `TabGioiThieu`.
- Callback dùng tên mặc định App Designer sinh ra: `<TenNut>Pushed`, ví dụ `Nghiem_TinhButtonPushed`.

### 3.2. Tên file và tên hàm

- Tên file `.m` **viết thường, không dấu, nối bằng `_`**, và **trùng tên hàm** bên trong (`chiadoi.m` chứa `function ... = chiadoi(...)`).
- Mỗi file chỉ chứa **một hàm chính** (có thể kèm hàm con ở cuối file).
- Không dùng `disp`, `input`, `plot` trong file hàm. Hàm chỉ tính và trả kết quả, việc hiển thị do app làm.
- Lỗi đầu vào thì báo bằng `error('Thông báo tiếng Việt ...')`. App sẽ bắt lỗi và hiện hộp thoại.

### 3.3. Danh sách component theo tab

#### Tab Nghiệm (`TabNghiem`) – Bằng

| Component | Tên | Ghi chú |
|---|---|---|
| Nhập phương trình | `Nghiem_PhuongTrinhEdit` | text, ví dụ `x^3 - x - 2` |
| Nhập khoảng phân ly nghiệm | `Nghiem_KhoangEdit` | text, 2 số `a b`, ví dụ `1 2` |
| Nhập sai số cho phép | `Nghiem_SaiSoEdit` | numeric |
| Chọn phương pháp | `Nghiem_PhuongPhapDropDown` | `Chia đôi`, `Lặp`, `Newton (tiếp tuyến)` |
| Nút tính | `Nghiem_TinhButton` | callback `Nghiem_TinhButtonPushed` |
| Kết quả nghiệm | `Nghiem_KetQuaEdit` | chỉ đọc |
| Số lần lặp | `Nghiem_SoLanLapEdit` | chỉ đọc |
| Đồ thị hàm số | `Nghiem_Axes` | |

#### Tab Nội suy (`TabNoiSuy`) – Duy

| Component | Tên | Ghi chú |
|---|---|---|
| Nhập dữ liệu x | `NoiSuy_XEdit` | text, ví dụ `1 2 3 4 5` |
| Nhập dữ liệu y | `NoiSuy_YEdit` | text |
| Chọn phương pháp | `NoiSuy_PhuongPhapDropDown` | `Newton`, `Lagrange` |
| Nút tính | `NoiSuy_TinhButton` | callback `NoiSuy_TinhButtonPushed` |
| Kết quả đa thức nội suy | `NoiSuy_DaThucTextArea` | chỉ đọc |
| Nhập giá trị cần nội suy | `NoiSuy_GiaTriEdit` | numeric |
| Kết quả nội suy | `NoiSuy_KetQuaEdit` | chỉ đọc |
| Đồ thị | `NoiSuy_Axes` | |

#### Tab Hồi quy (`TabHoiQuy`) – Đạt

| Component | Tên | Ghi chú |
|---|---|---|
| Nhập dữ liệu x | `HoiQuy_XEdit` | text |
| Nhập dữ liệu y | `HoiQuy_YEdit` | text |
| Chọn phương pháp | `HoiQuy_PhuongPhapDropDown` | `Tuyến tính`, `Hàm mũ`, `Mũ e`, `Logarit` |
| Nút tính | `HoiQuy_TinhButton` | callback `HoiQuy_TinhButtonPushed` |
| Kết quả phương trình hồi quy | `HoiQuy_PhuongTrinhTextArea` | chỉ đọc, gồm phương trình và R² |
| Nhập giá trị cần dự đoán | `HoiQuy_GiaTriEdit` | numeric |
| Kết quả dự đoán | `HoiQuy_DuDoanEdit` | chỉ đọc |
| Đồ thị | `HoiQuy_Axes` | |

#### Tab Đạo hàm (`TabDaoHam`) – Toàn

| Component | Tên | Ghi chú |
|---|---|---|
| Nhập dữ liệu x | `DaoHam_XEdit` | text, các điểm cách đều |
| Nhập dữ liệu y | `DaoHam_YEdit` | text |
| Nhập hàm số | `DaoHam_HamEdit` | text. **Có nội dung thì tính theo hàm, để trống thì tính theo dữ liệu x, y** |
| Nhập bước h | `DaoHam_HEdit` | numeric, chỉ dùng khi tính theo hàm |
| Chọn sai số | `DaoHam_SaiSoDropDown` | `O(h)`, `O(h^2)` |
| Chọn phương pháp | `DaoHam_PhuongPhapDropDown` | `Xấp xỉ tiến`, `Xấp xỉ lùi`, `Xấp xỉ trung tâm` |
| Nhập giá trị cần tính đạo hàm | `DaoHam_GiaTriEdit` | numeric (x0) |
| Nút tính | `DaoHam_TinhButton` | callback `DaoHam_TinhButtonPushed` |
| Kết quả | `DaoHam_KetQuaEdit` | chỉ đọc |
| Chữ "Hoặc", ghi chú | `DaoHam_HoacLabel`, `DaoHam_GhiChuLabel` | |

#### Tab Tích phân (`TabTichPhan`) – Toàn

| Component | Tên | Ghi chú |
|---|---|---|
| Nhập dữ liệu x | `TichPhan_XEdit` | text, tăng dần |
| Nhập dữ liệu y | `TichPhan_YEdit` | text |
| Nhập hàm số | `TichPhan_HamEdit` | text. **Có nội dung thì tính theo hàm + cận + N, để trống thì tính theo dữ liệu x, y** |
| Chọn phương pháp | `TichPhan_PhuongPhapDropDown` | `Hình thang`, `Simpson 1/3`, `Simpson 3/8` |
| Nhập cận tích phân | `TichPhan_CanEdit` | text, 2 số `a b` |
| Nhập N | `TichPhan_NEdit` | numeric, số khoảng chia |
| Nút tính | `TichPhan_TinhButton` | callback `TichPhan_TinhButtonPushed` |
| Kết quả | `TichPhan_KetQuaEdit` | chỉ đọc |
| Chữ "Hoặc", ghi chú | `TichPhan_HoacLabel`, `TichPhan_GhiChuLabel` | |

#### Tab Giới thiệu nhóm (`TabGioiThieu`) – Bằng

| Component | Tên |
|---|---|
| Tiêu đề | `GioiThieu_TieuDeLabel` |
| Nội dung giới thiệu | `GioiThieu_NoiDungTextArea` |

---

## 4. Cú pháp các hàm phải viết (BẮT BUỘC đúng)

Callback trong app gọi các hàm dưới đây **đúng tên, đúng thứ tự tham số và đúng thứ tự giá trị trả về**.
Viết khác đi thì app sẽ lỗi khi bấm nút. Muốn đổi cú pháp thì báo Bằng trước.

Quy ước chung: `x`, `y` là **vector hàng**; `f`, `g` là **function handle đã vector hóa** (nhận vector, trả vector).

### Bằng – hàm dùng chung + Tab Nghiệm

| Hàm | Mô tả |
|---|---|
| `f = chuoi2ham(s)` | Chuỗi `'x^3 - x - 2'` → function handle `@(x) x.^3 - x - 2` (tự đổi `^ * /` thành `.^ .* ./`). |
| `v = chuoi2vec(s)` | Chuỗi `'1 2 3'`, `'1, 2, 3'` hoặc `'[1 2 3]'` → vector hàng `[1 2 3]`. |
| `[x, n] = chiadoi(f, a, b, tol)` | Phương pháp chia đôi trên `[a, b]`. `x`: nghiệm, `n`: số lần lặp. |
| `[x, n] = lap_don(f, g, x0, tol)` | Phương pháp lặp đơn. `g` có thể là `[]` (app đang truyền `[]`); khi đó hàm tự tạo hàm lặp `g` từ `f`. |
| `[x, n] = newton_raphson(f, a, b, tol)` | Phương pháp Newton (tiếp tuyến) trên `[a, b]`. |

> Các hàm tìm nghiệm có thể trả thêm output (ví dụ bảng các lần lặp), nhưng **2 output đầu phải là `x, n`**.

### Duy – Tab Nội suy

| Hàm | Mô tả |
|---|---|
| `[P, fq, D, sN] = noisuy_newton(x, y, xq)` | `P`: hệ số đa thức (dùng được với `polyval`, bậc cao → thấp). `fq = P(xq)`. `D`: bảng tỷ sai phân, **hàng 1 là các hệ số c0, c1, …**. `sN`: chuỗi đa thức dạng Newton. |
| `[P, fq] = noisuy_lagrange(x, y, xq)` | Như trên, theo Lagrange. |
| `s = dathuc2str(P)` | Vector hệ số → chuỗi đa thức dễ đọc, ví dụ `'2x^2 - 3x + 1'`. |

### Đạt – Tab Hồi quy

| Hàm | Mô tả |
|---|---|
| `[a, b, R2, f, s] = hoiquy_tuyentinh(x, y)` | y = a + b·x |
| `[a, b, R2, f, s] = hoiquy_mu(x, y)` | y = a·b^x |
| `[a, b, R2, f, s] = hoiquy_mu_e(x, y)` | y = a·e^(b·x) |
| `[a, b, R2, f, s] = hoiquy_logarit(x, y)` | y = a + b·ln(x) (yêu cầu x > 0) |
| `R2 = heso_xacdinh(y, yhat)` | Hệ số xác định R², dùng chung cho 4 hàm trên. |

Output: `a, b` là hệ số; `R2` là hệ số xác định; `f` là function handle của hàm hồi quy (vector hóa); `s` là chuỗi phương trình, ví dụ `'y = 0.05 + 1.99x'`.

### Toàn – Tab Đạo hàm + Tab Tích phân

| Hàm | Mô tả |
|---|---|
| `d = daoham_xapxi(fv, h, pp, bac)` | `fv = [f(x0-2h) f(x0-h) f(x0) f(x0+h) f(x0+2h)]` (điểm nào không có dữ liệu thì là `NaN`). `pp`: `'tien'`, `'lui'`, `'trungtam'`. `bac`: `1` = O(h), `2` = O(h^2). Trả về đạo hàm xấp xỉ tại x0. Thiếu điểm cần dùng thì `error(...)`. |
| `I = tichphan_hinhthang(x, y)` | Hình thang trên các điểm `(x, y)`. |
| `I = simpson13(x, y)` | Simpson 1/3. Số khoảng `N = numel(x) - 1` phải **chẵn**, sai thì `error(...)`. |
| `I = simpson38(x, y)` | Simpson 3/8. `N` phải **chia hết cho 3**, sai thì `error(...)`. |

> App tự tạo `x = linspace(a, b, N+1)`, `y = f(x)` khi người dùng nhập hàm số, nên các hàm tích phân chỉ cần nhận `(x, y)`.

---

## 5. Quy trình làm việc với Git (để các phần không ảnh hưởng nhau)

### Nguyên tắc

1. **Chỉ Bằng commit file `UngDungPPT.mlapp`.** File `.mlapp` là file nhị phân, Git không merge được. Hai người cùng sửa thì sẽ mất code của một người.
2. **Mỗi người làm trên branch riêng** (`bang`, `duy`, `dat`, `toan`) và **chỉ sửa các file `.m` của mình** (mục 2).
3. **Mỗi người TỰ commit và TỰ push bằng tài khoản GitHub của mình**, không gửi file qua Zalo nhờ người khác commit hộ. Báo cáo có 1 điểm cho việc dùng GitHub để cộng tác, và lịch sử commit, Pull Request của từng người là bằng chứng. Nên commit nhiều lần nhỏ (mỗi hàm xong là commit) thay vì một lần cuối.
4. Hàm dùng chung (`chuoi2ham.m`, `chuoi2vec.m`) do Bằng viết. Cần sửa thì báo Bằng.
5. Cần thêm, bớt, đổi tên component hoặc đổi callback: nhắn Bằng, không tự sửa rồi lưu đè `.mlapp`.

> Bằng chưa viết xong `chuoi2ham.m` / `chuoi2vec.m` mà mình cần test trên app? Cứ test hàm của mình trực tiếp trong Command Window (mục 5.3), không cần chờ.

### 5.1. Lần đầu: lấy code về

```bash
git clone https://github.com/phamcaobang0612/DoAnPhuongPhapTinh.git
cd DoAnPhuongPhapTinh
git checkout -b duy        # thay "duy" bằng branch của mình: bang / dat / toan
```

### 5.2. Mỗi lần làm việc

```bash
# 1. Cập nhật code mới nhất từ main về branch của mình
git checkout duy
git pull origin main

# 2. Viết / sửa CÁC FILE .m CỦA MÌNH trong MATLAB

# 3. Kiểm tra: chỉ có file của mình bị thay đổi
git status
#    Nếu thấy UngDungPPT.mlapp bị đổi (do lỡ bấm Save trong App Designer) thì bỏ thay đổi đó:
git restore UngDungPPT.mlapp

# 4. Commit đúng file của mình (KHÔNG dùng "git add ." hay "git add -A")
git add noisuy_newton.m noisuy_lagrange.m
git commit -m "Duy: viet ham noi suy Newton va Lagrange"
git push origin duy
```

### 5.3. Kiểm tra trước khi gửi

1. Chạy thử từng hàm trong Command Window với ví dụ có đáp án, ví dụ:
   ```matlab
   [P, fq] = noisuy_lagrange([1 2 3], [1 4 9], 2.5)   % fq phải bằng 6.25
   ```
2. Chạy app: gõ `UngDungPPT` trong Command Window (hoặc mở `.mlapp` rồi bấm **Run**). Vào tab của mình, bấm nút tính và xem kết quả, đồ thị.
   Các tab của người khác báo lỗi "Undefined function" là bình thường nếu họ chưa đẩy file lên.
3. Khi đóng App Designer, nếu được hỏi lưu `.mlapp` thì chọn **Don't Save**.

### 5.4. Gửi bài: tạo Pull Request

1. Trên GitHub, mở **Pull requests → New pull request**, base: `main` ← compare: `duy`.
2. Ghi rõ đã làm hàm nào và đã test thế nào.
3. Bằng review rồi merge vào `main`.

Muốn sửa code callback của tab mình (ví dụ đổi cách hiển thị kết quả): đừng sửa `.mlapp`.
Hãy copy callback đó từ Code View vào file `callbacks/<Ten>_callbacks.m` (ví dụ `callbacks/Duy_callbacks.m`), sửa trong file đó rồi commit lên branch của mình.
Bằng sẽ dán vào `.mlapp` chính và commit.

### 5.5. Việc của Bằng khi merge

1. Merge Pull Request của các thành viên vào `main` (chỉ gồm file `.m`, không xung đột).
2. Nếu có file `callbacks/<Ten>_callbacks.m`: mở `.mlapp`, dán code vào callback tương ứng, chạy thử, lưu, rồi commit `.mlapp`.
3. Nhắn cả nhóm `git pull origin main` để cập nhật.

---

## 6. Phân công báo cáo Word (30%)

Mỗi người viết phần của mình vào một file Word riêng, đặt tên `BaoCao_<Ten>.docx`, rồi gửi Bằng ghép.
File Word **không** commit lên GitHub; chỉ bản PDF cuối cùng được commit vào `docs/`.

| TT | Mục báo cáo | Điểm | Người viết |
|---|---|---|---|
| 1 | Bìa, giới thiệu đề tài, danh sách thành viên (họ tên, MSSV) | 1.0 | Bằng |
| 2 | Minh họa thuật toán cho từng phương pháp: ý tưởng, công thức, các bước (lưu đồ hoặc mã giả), điều kiện dùng | 2.5 | **Mỗi người viết phần phương pháp mình làm** |
| 3 | Mô tả hoạt động của ứng dụng: từng tab gồm ô nhập nào, cách dùng, kết quả hiển thị ra sao | 1.5 | Bằng (ảnh giao diện ở `docs/images/`) |
| 4 | Minh họa kết quả cho từng phương pháp: ảnh chụp app khi chạy + bảng test (đề bài, kết quả app, đáp án đúng, sai số) | 2.0 | **Mỗi người làm cho phương pháp của mình** (lấy số liệu từ file test) |
| 5 | Hạn chế, trường hợp chưa giải quyết được, hướng khắc phục | 1.0 | **Mỗi người ghi 2–3 ý cho phần mình**, Bằng tổng hợp |
| 6 | Dùng GitHub để cộng tác: link repo, ảnh chụp lịch sử commit, Pull Request, branch | 1.0 | Bằng |
| 7 | Đánh giá nhóm: phân công, nội dung từng người làm, tự chấm điểm theo tiêu chí, % đóng góp (tổng 100%) | 1.0 | Cả nhóm thống nhất, Bằng ghi |

**Phần mỗi người phải nộp cho Bằng** (cho từng phương pháp mình phụ trách):
1. Thuật toán: công thức + các bước + lưu đồ hoặc mã giả.
2. Ít nhất 1 ví dụ test có đáp án: ảnh chụp app khi chạy + kết quả file test.
3. Hạn chế của phương pháp hoặc của code (ví dụ: chia đôi cần f(a)·f(b) < 0, Simpson 1/3 cần N chẵn, Newton có thể không hội tụ khi f'(x) ≈ 0…).
4. Tóm tắt những gì mình đã làm (dùng cho mục 7).

**Gợi ý ví dụ test có đáp án:**

| Phương pháp | Ví dụ | Đáp án |
|---|---|---|
| Nghiệm | x³ − x − 2 = 0 trên [1, 2] | x ≈ 1.5213797 |
| Nội suy | x = 1 2 3, y = 1 4 9, tính tại 2.5 | 6.25 |
| Hồi quy tuyến tính | x = 1 2 3 4, y = 3 5 7 9 | y = 1 + 2x, R² = 1 |
| Hồi quy mũ e | x = 0 1 2, y = 1 e e² | y = e^x |
| Đạo hàm | f(x) = sin(x) tại x0 = 0 | 1 |
| Tích phân | x² trên [0, 3] (dữ liệu mặc định của app) | 9 (Simpson cho đúng 9) |

---

## 7. Trước khi nộp bài (Bằng kiểm tra)

- [ ] Đã merge đủ Pull Request của 4 người; trên `main` có đủ các file `.m` ở mục 2.
- [ ] Mở app, chạy thử **đủ 25 tiêu chí** ở bảng mục 2 với dữ liệu mặc định, không có tab nào báo lỗi.
- [ ] Chạy đủ 4 file test, kết quả khớp đáp án.
- [ ] Đã điền MSSV vào tab Giới thiệu nhóm.
- [ ] Xuất thêm bản `.m` để chạy trên MATLAB cũ: trong App Designer bấm **Save ▾ → Export to .m File**, lưu thành `UngDungPPT_exported.m`, rồi commit.
- [ ] Nén thư mục nộp gồm: `UngDungPPT.mlapp`, `UngDungPPT_exported.m`, tất cả file `.m` và báo cáo PDF.
