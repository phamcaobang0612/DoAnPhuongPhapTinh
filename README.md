# Nhóm Lazy Guys

Đồ án Phương pháp tính, làm bằng MATLAB App Designer.

## Phân chia nhiệm vụ

| Thành viên | Nhánh | Phần làm | File |
|---|---|---|---|
| Phạm Cao Bằng | `bang` | Giao diện, tab Nghiệm, tab Giới thiệu, quản lý GitHub, tổng hợp báo cáo | `chuoi2ham.m`, `chuoi2vec.m`, `chiadoi.m`, `lap_don.m`, `newton_raphson.m`, `test_nghiem.m` |
| Văn Phú Duy | `duy` | Tab Nội suy | `noisuy_newton.m`, `noisuy_lagrange.m`, `dathuc2str.m`, `test_noisuy.m` |
| Đinh Tiến Đạt | `dat` | Tab Hồi quy | `hoiquy_tuyentinh.m`, `hoiquy_mu.m`, `hoiquy_mu_e.m`, `hoiquy_logarit.m`, `heso_xacdinh.m`, `test_hoiquy.m` |
| Đặng Gia Toàn | `toan` | Tab Đạo hàm (tiến, lùi, trung tâm), tab Tích phân (hình thang, Simpson 1/3, Simpson 3/8) | `daoham_xapxi.m`, `tichphan_hinhthang.m`, `simpson13.m`, `simpson38.m`, `test_daoham_tichphan.m` |

## Cấu trúc thư mục

```
DoAnPhuongPhapTinh/
├── UngDungPPT.mlapp            giao diện chính
├── README.md
├── docs/images/                ảnh chụp giao diện
├── minhchung/                  ảnh minh chứng làm việc nhóm
│
├── chuoi2ham.m                 Bằng
├── chuoi2vec.m
├── chiadoi.m
├── lap_don.m
├── newton_raphson.m
├── test_nghiem.m
│
├── noisuy_newton.m             Duy
├── noisuy_lagrange.m
├── dathuc2str.m
├── test_noisuy.m
│
├── hoiquy_tuyentinh.m          Đạt
├── hoiquy_mu.m
├── hoiquy_mu_e.m
├── hoiquy_logarit.m
├── heso_xacdinh.m
├── test_hoiquy.m
│
├── daoham_xapxi.m              Toàn
├── tichphan_hinhthang.m
├── simpson13.m
├── simpson38.m
└── test_daoham_tichphan.m
```

## Các mục cần làm và tự chấm

| TT | Nội dung | Điểm | Tự chấm | Ghi chú |
|---|---|---|---|---|
| 1 | Thiết kế được giao diện Tab Nghiệm | 0.4 | 0.4 | TabNghiem |
| 2 | Thiết kế được giao diện Tab Nội suy | 0.4 | 0.4 | TabNoiSuy |
| 3 | Thiết kế được giao diện Tab Hồi quy | 0.4 | 0.4 | TabHoiQuy |
| 4 | Thiết kế được giao diện Tab Đạo hàm | 0.4 | 0.4 | TabDaoHam |
| 5 | Thiết kế được giao diện Tab Tích phân | 0.4 | 0.4 | TabTichPhan |
| 6 | Thiết kế được giao diện Tab Giới thiệu nhóm | 0.4 | 0.4 | TabGioiThieu |
| 7 | Tìm được nghiệm dùng phương pháp Chia đôi | 0.4 | 0.4 | `chiadoi.m` |
| 8 | Tìm được nghiệm dùng phương pháp Lặp | 0.4 | 0.4 | `lap_don.m` |
| 9 | Tìm được nghiệm dùng phương pháp Newton | 0.4 | 0.4 | `newton_raphson.m` |
| 10 | Vẽ được hàm số cần tìm nghiệm | 0.4 | 0.4 | Nghiem_Axes |
| 11 | Tìm được đa thức nội suy Newton | 0.4 | 0.4 | `noisuy_newton.m` |
| 12 | Dự đoán được giá trị cần nội suy với nội suy Newton | 0.4 | 0.4 | `noisuy_newton.m` |
| 13 | Tìm được đa thức nội suy Lagrange | 0.4 | 0.4 | `noisuy_lagrange.m` |
| 14 | Dự đoán được giá trị cần nội suy với nội suy Lagrange | 0.4 | 0.4 | `noisuy_lagrange.m` |
| 15 | Tìm được và vẽ phương trình hồi quy tuyến tính | 0.4 | 0.4 | `hoiquy_tuyentinh.m` |
| 16 | Tìm được và vẽ phương trình hồi quy hàm mũ | 0.4 | 0.4 | `hoiquy_mu.m` |
| 17 | Tìm được và vẽ phương trình hồi quy mũ e | 0.4 | 0.4 | `hoiquy_mu_e.m` |
| 18 | Tính được đạo hàm cho dữ liệu x, y | 0.4 | 0.4 | `daoham_xapxi.m` |
| 19 | Tính được đạo hàm từ hàm số | 0.4 | 0.4 | `daoham_xapxi.m` |
| 20 | Thay đổi được phương pháp tính đạo hàm: tiến, lùi, trung tâm | 0.4 | 0.4 | `daoham_xapxi.m` |
| 21 | Tính được tích phân hình thang từ x, y | 0.4 | 0.4 | `tichphan_hinhthang.m` |
| 22 | Tính được tích phân hình thang từ hàm số nhập vào | 0.4 | 0.4 | `tichphan_hinhthang.m` |
| 23 | Tính được tích phân bằng phương pháp Simpson 1/3 | 0.4 | 0.4 | `simpson13.m` |
| 24 | Tính được tích phân bằng phương pháp Simpson 3/8 | 0.4 | 0.4 | `simpson38.m` |
| 25 | Có sử dụng hàm cho từng phương pháp | 0.4 | 0.4 | 17 file hàm .m |

## Đánh giá thành viên

| Thành viên | Tỷ lệ đóng góp | Ghi chú |
|---|---|---|
| Phạm Cao Bằng | 25% | Hoàn thành đủ Giao diện, Tab Nghiệm, quản lý GitHub, tổng hợp báo cáo |
| Đinh Tiến Đạt | 25% | Hoàn thành đủ Tab Hồi quy (làm thêm mô hình logarit), kiểm thử và báo cáo |
| Văn Phú Duy | 25% | Hoàn thành đủ Tab Nội suy, kiểm thử và báo cáo |
| Đặng Gia Toàn | 25% | Hoàn thành đủ Tab Đạo hàm, Tab Tích phân, kiểm thử và báo cáo |
| Tổng | 100% | |

## Minh chứng làm việc nhóm

Bằng tạo repo rồi mời các bạn vào làm chung.

![Mời thành viên vào repo](minhchung/Collaborators.jpg)

Mỗi người làm trên một nhánh riêng, làm xong thì tạo Pull Request vào `main`.

![Các nhánh của nhóm](minhchung/pull_request.jpg)

Gộp phần Nội suy của Duy.

![Merge nhánh duy](minhchung/merge_duy.jpg)

Gộp phần Hồi quy của Đạt.

![Merge nhánh dat](minhchung/merge_dat.jpg)

Sau khi gộp, các file của Đạt đã có trên `main`.

![File của Đạt trên main](minhchung/merge_dat_ketqua.jpg)

Gộp phần Đạo hàm và Tích phân của Toàn.

![Merge nhánh toan](minhchung/merge_toan.jpg)

Kéo code mới nhất từ `main` về máy để chạy thử.

![git pull từ main](minhchung/update_file_tu_github.jpg)
