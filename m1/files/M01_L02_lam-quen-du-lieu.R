# ===================================================
# Mô-đun 1 - Bài 2: Làm quen với dữ liệu trong R
# Mục tiêu: Đọc file CSV và xem nhanh một bảng dữ liệu
# Dữ liệu: class_survey.csv - khảo sát lớp 10A (dữ liệu giả lập)
# Lưu ý: để file CSV cùng thư mục với script, rồi chọn
#        Session > Set Working Directory > To Source File Location
# ===================================================

# 1. Đọc dữ liệu ----
survey <- read.csv("class_survey.csv")

# 2. Xem nhanh bảng dữ liệu ----
head(survey)     # 6 dòng đầu tiên
nrow(survey)     # [1] 40   (40 học sinh = 40 đơn vị quan sát)
ncol(survey)     # [1] 7    (7 biến)
names(survey)    # tên các biến (cột)
str(survey)      # kiểu của từng biến: chr = định tính, num/int = định lượng

# 3. Lấy ra một biến bằng dấu $ ----
survey$diem_toan          # điểm Toán của cả 40 bạn
survey$diem_toan[1]       # [1] 6      (bạn đầu tiên, HS01)
survey$phuong_tien[1:3]   # [1] "Xe buýt" "Xe máy điện" "Bố mẹ đưa"

# 4. Lấy ra dòng và cột bằng [dòng, cột] ----
survey[2, ]                 # toàn bộ thông tin của bạn HS02
survey[1:3, c("ma_hs", "diem_toan")]

# 5. Diễn giải ----
# Bảng có 40 dòng (40 học sinh) và 7 cột (7 biến).
# Mỗi dòng là một đơn vị quan sát, mỗi cột là một biến.
