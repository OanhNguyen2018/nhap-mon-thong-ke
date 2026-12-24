# ===================================================
# Mô-đun 2 - Bài 2: Biểu đồ tần số (histogram) và hình dạng dữ liệu
# Mục tiêu: Vẽ histogram, chọn độ rộng thùng, nhận ra hình dạng phân phối
# Dữ liệu: class_survey.csv, hanoi_weather.csv (dữ liệu giả lập)
# ===================================================

# 0. Chuẩn bị ----
library(ggplot2)
survey  <- read.csv("class_survey.csv")
weather <- read.csv("hanoi_weather.csv")

# 1. Nhìn nhanh bằng base R ----
hist(survey$diem_toan)

# 2. ggplot2 từng lớp ----
# Bước 1: histogram mặc định (R tự chọn 30 thùng và báo nhắc)
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram()

# Bước 2: chọn độ rộng thùng = 0,5 điểm, thùng bắt đầu ở số tròn (boundary = 0)
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 0.5, boundary = 0)

# Bước 3: tô màu và viền trắng để tách các cột
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white")

# Bước 4: thêm đường trung bình (cam) và trung vị (đứt nét)
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white") +
  geom_vline(xintercept = mean(survey$diem_toan), colour = "#F08A24", linewidth = 1.5) +
  geom_vline(xintercept = median(survey$diem_toan), linetype = "dashed", linewidth = 1)

# Bước 5: tiêu đề, tên trục và giao diện
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 0.5, boundary = 0, fill = "#1C9C8C", colour = "white") +
  geom_vline(xintercept = mean(survey$diem_toan), colour = "#F08A24", linewidth = 1.5) +
  geom_vline(xintercept = median(survey$diem_toan), linetype = "dashed", linewidth = 1) +
  labs(title = "Điểm Toán của lớp 10A",
       subtitle = "Đường cam: trung bình · Đường đứt: trung vị",
       x = "Điểm Toán", y = "Số học sinh") +
  theme_minimal(base_size = 14)

# 3. Độ rộng thùng thay đổi hình ảnh ----
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 0.25, boundary = 0, fill = "#1C9C8C", colour = "white") +
  labs(title = "Thùng quá hẹp (0,25): lởm chởm", x = "Điểm Toán", y = "Số học sinh") +
  theme_minimal(base_size = 14)
ggplot(survey, aes(x = diem_toan)) +
  geom_histogram(binwidth = 2, boundary = 0, fill = "#1C9C8C", colour = "white") +
  labs(title = "Thùng quá rộng (2): mất chi tiết", x = "Điểm Toán", y = "Số học sinh") +
  theme_minimal(base_size = 14)

# 4. Hình dạng: lệch phải (tiền tiêu vặt) ----
ggplot(survey, aes(x = tien_tieu_vat)) +
  geom_histogram(binwidth = 50, boundary = 0, fill = "#F08A24", colour = "white") +
  labs(title = "Tiền tiêu vặt: lệch phải, có một giá trị ngoại lai",
       x = "Nghìn đồng/tuần", y = "Số học sinh") +
  theme_minimal(base_size = 14)

# 5. Hình dạng: hai đỉnh (nhiệt độ Hà Nội) ----
ggplot(weather, aes(x = nhiet_do)) +
  geom_histogram(binwidth = 2, boundary = 0, fill = "#4678C8", colour = "white") +
  labs(title = "Nhiệt độ tháng ở Hà Nội: hai đỉnh (mùa lạnh và mùa nóng)",
       x = "Nhiệt độ trung bình tháng (°C)", y = "Số tháng") +
  theme_minimal(base_size = 14)

# 6. Diễn giải ----
# Điểm Toán có dạng gần đối xứng, nhiều bạn quanh 6-7 điểm.
# Tiền tiêu vặt lệch phải; nhiệt độ có hai đỉnh vì Hà Nội có mùa lạnh và mùa nóng.
