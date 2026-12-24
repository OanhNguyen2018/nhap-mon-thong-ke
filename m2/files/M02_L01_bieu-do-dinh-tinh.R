# ===================================================
# Mô-đun 2 - Bài 1: Biểu đồ cho biến định tính
# Mục tiêu: Vẽ biểu đồ cột và biểu đồ cột nhóm, làm đẹp từng bước với ggplot2
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

# 0. Chuẩn bị ----
library(ggplot2)  # cài 1 lần: install.packages("ggplot2")
survey <- read.csv("class_survey.csv")

# 1. Nhìn nhanh bằng base R ----
barplot(table(survey$phuong_tien))

# 2. ggplot2: xây biểu đồ từng lớp ----
# Công thức: ggplot(dữ liệu, aes(trục)) + hình vẽ (geom)

# Bước 1: dữ liệu + trục x + cột
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar()

# Bước 2: sắp xếp cột từ cao đến thấp (dễ so sánh hơn)
transport_order <- names(sort(table(survey$phuong_tien), decreasing = TRUE))
survey$phuong_tien <- factor(survey$phuong_tien, levels = transport_order)
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar()

# Bước 3: tô màu cho cột
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar(fill = "#1C9C8C")

# Bước 4: thêm tiêu đề và tên trục bằng tiếng Việt
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar(fill = "#1C9C8C") +
  labs(title = "Học sinh lớp 10A đến trường bằng gì?",
       subtitle = "Dữ liệu giả lập, 40 học sinh",
       x = "Phương tiện", y = "Số học sinh")

# Bước 5: ghi con số lên đầu mỗi cột
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar(fill = "#1C9C8C") +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.5, size = 5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +  # chừa chỗ cho con số
  labs(title = "Học sinh lớp 10A đến trường bằng gì?",
       subtitle = "Dữ liệu giả lập, 40 học sinh",
       x = "Phương tiện", y = "Số học sinh")

# Bước 6: chọn giao diện gọn gàng (theme)
ggplot(survey, aes(x = phuong_tien)) +
  geom_bar(fill = "#1C9C8C") +
  geom_text(stat = "count", aes(label = after_stat(count)), vjust = -0.5, size = 5) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.12))) +  # chừa chỗ cho con số
  labs(title = "Học sinh lớp 10A đến trường bằng gì?",
       subtitle = "Dữ liệu giả lập, 40 học sinh",
       x = "Phương tiện", y = "Số học sinh") +
  theme_minimal(base_size = 14)

# 3. Biểu đồ cột nhóm: hai biến định tính ----
# fill = gioi_tinh: tô màu theo giới tính; position = "dodge": đặt cột cạnh nhau
ggplot(survey, aes(x = phuong_tien, fill = gioi_tinh)) +
  geom_bar(position = "dodge") +
  scale_fill_manual(values = c("Nam" = "#1C9C8C", "Nữ" = "#F08A24")) +
  labs(title = "Phương tiện đến trường theo giới tính",
       x = "Phương tiện", y = "Số học sinh", fill = "Giới tính") +
  theme_minimal(base_size = 14)

# position = "fill": mỗi cột cao 100%, so sánh TỈ LỆ thay vì số lượng
ggplot(survey, aes(x = gioi_tinh, fill = phuong_tien)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = function(x) paste0(x * 100, "%")) +
  scale_fill_manual(values = c("#1C9C8C", "#F08A24", "#4678C8", "#825AB4")) +
  labs(title = "Tỉ lệ phương tiện trong mỗi giới tính",
       x = "Giới tính", y = "Tỉ lệ", fill = "Phương tiện") +
  theme_minimal(base_size = 14)

# 4. So sánh: biểu đồ tròn ----
pie(table(survey$phuong_tien), main = "Khó so sánh: lát nào lớn hơn?")

# 5. Diễn giải ----
# Xe máy điện là phương tiện phổ biến nhất (12 bạn). Biểu đồ cột giúp so sánh
# các nhóm dễ hơn biểu đồ tròn vì mắt so sánh chiều cao tốt hơn so sánh góc.
