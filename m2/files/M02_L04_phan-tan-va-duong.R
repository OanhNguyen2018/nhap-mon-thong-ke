# ===================================================
# Mô-đun 2 - Bài 4: Biểu đồ phân tán và biểu đồ đường
# Mục tiêu: Nhìn mối liên hệ giữa hai biến định lượng; vẽ sự thay đổi theo thời gian
# Dữ liệu: class_survey.csv, hanoi_weather.csv (dữ liệu giả lập)
# ===================================================

# 0. Chuẩn bị ----
library(ggplot2)
survey  <- read.csv("class_survey.csv")
weather <- read.csv("hanoi_weather.csv")

# 1. Nhìn nhanh bằng base R ----
plot(survey$gio_tu_hoc, survey$diem_toan)

# 2. Biểu đồ phân tán với ggplot2 từng lớp ----
# Bước 1: mỗi học sinh là một chấm
ggplot(survey, aes(x = gio_tu_hoc, y = diem_toan)) +
  geom_point()

# Bước 2: chấm to hơn, có màu, hơi trong suốt (thấy chấm chồng nhau)
ggplot(survey, aes(x = gio_tu_hoc, y = diem_toan)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7)

# Bước 3: thêm đường xu hướng
ggplot(survey, aes(x = gio_tu_hoc, y = diem_toan)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "#F08A24")

# Bước 4: tiêu đề và giao diện
ggplot(survey, aes(x = gio_tu_hoc, y = diem_toan)) +
  geom_point(size = 3, colour = "#1C9C8C", alpha = 0.7) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "#F08A24") +
  labs(title = "Tự học nhiều hơn, điểm Toán thường cao hơn",
       subtitle = "Mỗi chấm là một học sinh (dữ liệu giả lập)",
       x = "Giờ tự học mỗi ngày", y = "Điểm Toán") +
  theme_minimal(base_size = 14)

# 3. Không có mối liên hệ: giờ ngủ và điểm Toán ----
ggplot(survey, aes(x = gio_ngu, y = diem_toan)) +
  geom_jitter(width = 0.1, height = 0, size = 3, colour = "#825AB4", alpha = 0.7) +
  labs(title = "Giờ ngủ và điểm Toán: gần như không liên hệ",
       x = "Giờ ngủ mỗi đêm", y = "Điểm Toán") +
  theme_minimal(base_size = 14)

# 4. Biểu đồ đường: nhiệt độ theo tháng ----
# Bước 1: một đường cho mỗi năm (factor(nam) biến năm thành nhóm)
ggplot(weather, aes(x = thang, y = nhiet_do, colour = factor(nam))) +
  geom_line()

# Bước 2: thêm chấm, đủ 12 tháng trên trục, tiêu đề và giao diện
ggplot(weather, aes(x = thang, y = nhiet_do, colour = factor(nam))) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2.5) +
  scale_x_continuous(breaks = 1:12) +
  scale_colour_manual(values = c("2024" = "#1C9C8C", "2025" = "#F08A24")) +
  labs(title = "Nhiệt độ trung bình tháng ở Hà Nội",
       subtitle = "Dữ liệu giả lập, gần với khí hậu Hà Nội",
       x = "Tháng", y = "Nhiệt độ (°C)", colour = "Năm") +
  theme_minimal(base_size = 14)

# 5. Diễn giải ----
# Bạn tự học nhiều giờ hơn thường có điểm Toán cao hơn: hai biến có liên hệ thuận.
# Liên hệ KHÔNG có nghĩa là nguyên nhân (sẽ học ở M8).
# Nhiệt độ tăng dần đến tháng 6-7 rồi giảm: hai năm có hình dạng rất giống nhau.
