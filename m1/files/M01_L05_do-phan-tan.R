# ===================================================
# Mô-đun 1 - Bài 5: Đo độ phân tán
# Mục tiêu: Tính khoảng biến thiên, tứ phân vị, IQR, phương sai, độ lệch chuẩn
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Hai nhóm cùng trung bình nhưng khác độ phân tán ----
group_a <- c(6, 6.5, 7, 7.5, 8)
group_b <- c(4, 5, 7, 9, 10)
mean(group_a); mean(group_b)    # [1] 7   [1] 7
sd(group_a)                     # [1] 0.7905694
sd(group_b)                     # [1] 2.54951

# Hình dung: vẽ hai nhóm trên cùng một trục số
stripchart(list("Nhóm A" = group_a, "Nhóm B" = group_b),
           pch = 19, cex = 2, col = c("#1C9C8C", "#F08A24"),
           main = "Cùng trung bình 7, khác độ phân tán", xlab = "Điểm")
abline(v = 7, lty = 2)

# 2. Khoảng biến thiên = lớn nhất - nhỏ nhất ----
range(survey$diem_toan)         # [1] 4.25 9.25
diff(range(survey$diem_toan))   # [1] 5

# 3. Tứ phân vị và khoảng tứ phân vị (IQR) ----
quantile(survey$diem_toan)
#    0%    25%    50%    75%   100%
# 4.2500 6.0000 6.6250 7.0625 9.2500
IQR(survey$diem_toan)           # [1] 1.0625

# 4. Phương sai và độ lệch chuẩn ----
var(survey$diem_toan)           # [1] 0.9788061
sd(survey$diem_toan)            # [1] 0.9893463
sqrt(var(survey$diem_toan))     # bằng sd: độ lệch chuẩn là căn bậc hai của phương sai

# 5. Tóm tắt nhanh bằng summary() ----
summary(survey$diem_toan)

# 5b. Hình dung: khoảng ±1 độ lệch chuẩn quanh trung bình ----
m <- mean(survey$diem_toan)
s <- sd(survey$diem_toan)
c(m - s, m + s)     # [1] 5.591904 7.570596
# Đếm số bạn nằm trong khoảng (dấu & nghĩa là "và")
sum(survey$diem_toan >= m - s & survey$diem_toan <= m + s)   # [1] 27
hist(survey$diem_toan, breaks = seq(4, 9.5, 0.5), col = "lightblue",
     main = "Điểm Toán và khoảng ±1 độ lệch chuẩn", xlab = "Điểm Toán", ylab = "Số học sinh")
abline(v = m, col = "orange", lwd = 3)                  # trung bình
abline(v = c(m - s, m + s), col = "navy", lwd = 3, lty = 2)   # trung bình ± 1 SD

# 6. Diễn giải ----
# Điểm Toán của lớp thường cách trung bình (6,58) khoảng 0,99 điểm.
# 50% bạn ở giữa có điểm từ 6 đến khoảng 7,06 (7,0625).
