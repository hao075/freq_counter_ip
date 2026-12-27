

https://github.com/user-attachments/assets/0261dcab-dedd-499e-ba16-98adca218b18

# Dự Án FPGA/SoC: Custom IP `freq_counter_ip` — Đo Tần Số Tín Hiệu Vào Trong Cửa Sổ 1 s (Tối Đa 50 MHz)

**Môn học:** Thiết kế hệ thống nhúng  
**Sinh viên thực hiện:** Nguyễn Văn Hào — DT070215  
**Giảng viên hướng dẫn:** ThS. Nguyễn Thanh Ngọc  
**Đơn vị:** Học viện Kỹ thuật Mật mã (KMA)

---

## 1. Tổng quan đề tài

Đề tài xây dựng hệ thống đo tần số số hoàn chỉnh trên kit phát triển **Digilent Arty A7-35T** (chip Xilinx Artix-7 `xc7a35ticsg324-1L`) sử dụng kiến trúc **MicroBlaze SoC** kết hợp với khối IP tùy chỉnh **`freq_counter_ip`** giao tiếp qua chuẩn **AXI4-Lite**.

- **Nguyên lý:** Đo tần số trực tiếp (Direct Frequency Counting) bằng cách đếm số cạnh lên trong cửa sổ thời gian cố định **1 giây** (độ phân giải 1 Hz).
- **Đồng bộ tín hiệu:** Tín hiệu cần đo (`sig_in`) được đưa qua chuỗi 3 flip-flop đồng bộ vào miền xung nhịp hệ thống `S_AXI_ACLK` (100 MHz), tránh hoàn toàn lỗi metastable và lỗi placement khi dùng tín hiệu đo làm clock.
- **Kiểm chứng nội bộ:** Tích hợp module `test_sig_gen` tạo 4 mức tần số chuẩn (10 kHz, 1 MHz, 25 MHz, 50 MHz) chọn qua hai công tắc `SW1`, `SW0`, nối khép kín từ chân **JB1** sang **JA1** bằng dây jumper.
- **Hiển thị:** Phần mềm C (bare-metal) trên MicroBlaze đọc kết quả qua AXI4-Lite tại địa chỉ `0x44A00000`, chuyển đổi đơn vị (Hz, kHz, MHz) và gửi lên máy tính qua UART (9600 baud, 8N1).

---

https://github.com/user-attachments/assets/ae87bc33-77ae-4f4a-ba29-b3c271f10c0b



## 2. Cấu trúc thư mục

```text
freq_counter_ip/
├── freq_counter_ip/
│   └── constraints/
│       └── freq.xdc              # Tệp ràng buộc vật lý và gán chân Arty A7-35T
├── ip_repo/                      # Custom IP freq_counter_ip đã đóng gói
│   ├── bd/
│   ├── drivers/
│   ├── example_designs/
│   ├── hdl/                      # Mã nguồn Verilog (freq_counter_ip_v1_0.v, S_AXI.v)
│   ├── xgui/
│   └── component.xml
├── sw_src/
│   ├── lscript.ld                # Linker script
│   └── main.c                    # Mã nguồn C điều khiển và đọc tần số trên MicroBlaze
├── test_sig_gen/
│   └── test_sig_gen.v            # Module tạo 4 mức tần số kiểm chứng
├── vivado_proj/
│   ├── design_1.bd               # Block design MicroBlaze SoC
│   └── freq_test_top.xpr         # Dự án Vivado 2022.2
└── README.md
