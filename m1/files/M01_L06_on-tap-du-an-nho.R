# ===================================================
# Mô-đun 1 - Bài 6: Ôn tập và dự án nhỏ
# Mục tiêu: Mô tả một bộ dữ liệu bằng các con số thống kê
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Nhìn tổng quan ----
nrow(survey)          # [1] 40
summary(survey)

# 2. Biến định tính: giới tính ----
table(survey$gioi_tinh)                              # Nam 15, Nữ 25
round(prop.table(table(survey$gioi_tinh)) * 100, 1)  # Nam 37.5, Nữ 62.5

# 3. Biến định lượng: giờ tự học mỗi ngày ----
mean(survey$gio_tu_hoc)     # [1] 2.4625
median(survey$gio_tu_hoc)   # [1] 2.5
sd(survey$gio_tu_hoc)       # [1] 0.8502451

# 4. So sánh điểm Toán giữa hai nhóm giới tính ----
# tapply(biến số, biến nhóm, hàm): tính hàm cho từng nhóm
tapply(survey$diem_toan, survey$gioi_tinh, mean)
#      Nam       Nữ
#  6.75  6.48
tapply(survey$diem_toan, survey$gioi_tinh, sd)     # Nam 0.726, Nữ 1.120

# 4b. Hình dung: điểm Toán của từng nhóm ----
stripchart(diem_toan ~ gioi_tinh, data = survey, method = "jitter",
           pch = 19, col = c("#1C9C8C", "#F08A24"),
           main = "Điểm Toán theo giới tính (dữ liệu giả lập)", xlab = "Điểm Toán")

# 5. Diễn giải ----
# Lớp có 40 bạn, 62,5% là nữ. Trung bình mỗi bạn tự học khoảng 2,5 giờ/ngày.
# Điểm Toán trung bình của nam và nữ gần nhau (6,75 và 6,48), nhưng điểm của nữ phân tán hơn (độ lệch chuẩn 1,12 so với 0,73).
