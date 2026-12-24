# ===================================================
# Mô-đun 2 - Bài 3: Biểu đồ hộp (boxplot) và so sánh nhóm
# Mục tiêu: Đọc 5 con số tóm tắt, tìm giá trị ngoại lai, so sánh các nhóm
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

# 0. Chuẩn bị ----
library(ggplot2)
survey <- read.csv("class_survey.csv")

# 1. Năm con số tóm tắt ----
quantile(survey$diem_toan)
#     0%    25%    50%    75%   100%
# 4.2500 6.0000 6.6250 7.0625 9.2500

# 2. Quy tắc 1,5 × IQR để tìm giá trị ngoại lai ----
q1 <- quantile(survey$diem_toan, 0.25)    # 6
q3 <- quantile(survey$diem_toan, 0.75)    # 7.0625
iqr <- q3 - q1                            # 1.0625
q1 - 1.5 * iqr    # 4.40625  -> dưới mức này là ngoại lai
q3 + 1.5 * iqr    # 8.65625  -> trên mức này là ngoại lai
survey$diem_toan[survey$diem_toan < q1 - 1.5 * iqr | survey$diem_toan > q3 + 1.5 * iqr]
# [1] 4.25 9.25

# 3. Nhìn nhanh bằng base R ----
boxplot(survey$diem_toan, horizontal = TRUE)

# 4. ggplot2 từng lớp ----
# Bước 1: một hộp
ggplot(survey, aes(x = diem_toan)) +
  geom_boxplot()

# Bước 2: so sánh hai nhóm giới tính
ggplot(survey, aes(x = gioi_tinh, y = diem_toan)) +
  geom_boxplot()

# Bước 3: tô màu theo nhóm
ggplot(survey, aes(x = gioi_tinh, y = diem_toan, fill = gioi_tinh)) +
  geom_boxplot(show.legend = FALSE) +
  scale_fill_manual(values = c("Nam" = "#1C9C8C", "Nữ" = "#F08A24"))

# Bước 4: rắc thêm từng điểm dữ liệu lên trên hộp
ggplot(survey, aes(x = gioi_tinh, y = diem_toan, fill = gioi_tinh)) +
  geom_boxplot(show.legend = FALSE, alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.1, size = 2.5, alpha = 0.8, show.legend = FALSE) +
  scale_fill_manual(values = c("Nam" = "#1C9C8C", "Nữ" = "#F08A24"))

# Bước 5: tiêu đề và giao diện
ggplot(survey, aes(x = gioi_tinh, y = diem_toan, fill = gioi_tinh)) +
  geom_boxplot(show.legend = FALSE, alpha = 0.6, outlier.shape = NA) +
  geom_jitter(width = 0.1, size = 2.5, alpha = 0.8, show.legend = FALSE) +
  scale_fill_manual(values = c("Nam" = "#1C9C8C", "Nữ" = "#F08A24")) +
  labs(title = "Điểm Toán theo giới tính",
       subtitle = "Mỗi chấm là một học sinh (dữ liệu giả lập)",
       x = "Giới tính", y = "Điểm Toán") +
  theme_minimal(base_size = 14)

# 5. Giá trị ngoại lai: tiền tiêu vặt ----
ggplot(survey, aes(x = tien_tieu_vat, y = "")) +   # y = "": một hộp nằm ngang
  geom_boxplot(fill = "#F08A24", alpha = 0.6, outlier.colour = "red", outlier.size = 4) +
  labs(title = "Tiền tiêu vặt: chấm đỏ là giá trị ngoại lai (HS17)",
       x = "Nghìn đồng/tuần", y = NULL) +
  theme_minimal(base_size = 14)

# 6. Diễn giải ----
# Trung vị điểm Toán của nam (6,75) cao hơn nữ (6,25) một chút,
# nhưng hộp của nữ dài hơn: điểm của nữ phân tán hơn.
