# ===================================================
# Mô-đun 2 - Bài 5: Ngữ pháp ggplot2 và biểu đồ gây hiểu lầm
# Mục tiêu: Hiểu các lớp của ggplot2, chia ô (facet), lưu biểu đồ, nhận ra biểu đồ đánh lừa
# Dữ liệu: ride_trips.csv, rice_prices.csv (dữ liệu giả lập)
# ===================================================

# 0. Chuẩn bị ----
library(ggplot2)
trips <- read.csv("ride_trips.csv")
rice  <- read.csv("rice_prices.csv")

# 1. Các lớp của ggplot2 ----
# Lớp 1: dữ liệu và trục (chưa có hình gì)
p <- ggplot(trips, aes(x = quang_duong, y = gia_cuoc))
p

# Lớp 2: thêm chấm (geom)
p + geom_point()

# Lớp 3: tô màu theo loại xe (thêm một biến vào aes)
p + geom_point(aes(colour = loai_xe), size = 3)

# Lớp 4: nhãn
p + geom_point(aes(colour = loai_xe), size = 3) +
  labs(title = "Đi càng xa, giá cước càng cao",
       x = "Quãng đường (km)", y = "Giá cước (nghìn đồng)", colour = "Loại xe")

# Lớp 5: giao diện
chart <- p + geom_point(aes(colour = loai_xe), size = 3) +
  scale_colour_manual(values = c("Xe máy" = "#1C9C8C", "Ô tô" = "#F08A24")) +
  labs(title = "Đi càng xa, giá cước càng cao",
       subtitle = "60 chuyến xe công nghệ (dữ liệu giả lập)",
       x = "Quãng đường (km)", y = "Giá cước (nghìn đồng)", colour = "Loại xe") +
  theme_minimal(base_size = 14)
chart

# 2. Chia ô: mỗi loại xe một ô (facet) ----
chart + facet_wrap(~ loai_xe)

# 3. Lưu biểu đồ thành file ảnh ----
ggsave("bieu-do-gia-cuoc.png", chart, width = 8, height = 5, dpi = 150)

# 4. Biểu đồ gây hiểu lầm: trục bị cắt ----
rice_mean <- aggregate(gia_gao ~ cho, data = rice, FUN = mean)
rice_mean
#    cho gia_gao
# 1 Chợ A  15.840
# 2 Chợ B  16.475

# Đánh lừa: trục y bắt đầu từ 15,7 -> Chợ B trông đắt gấp nhiều lần
ggplot(rice_mean, aes(x = cho, y = gia_gao)) +
  geom_col(fill = "#D64541") +
  coord_cartesian(ylim = c(15.7, 16.5)) +
  labs(title = "Gây hiểu lầm: trục bắt đầu từ 15,7",
       x = NULL, y = "Giá gạo (nghìn đồng/kg)") +
  theme_minimal(base_size = 14)

# Trung thực: biểu đồ cột phải bắt đầu từ 0
ggplot(rice_mean, aes(x = cho, y = gia_gao)) +
  geom_col(fill = "#1C9C8C") +
  labs(title = "Trung thực: trục bắt đầu từ 0",
       x = NULL, y = "Giá gạo (nghìn đồng/kg)") +
  theme_minimal(base_size = 14)

# 5. Diễn giải ----
# Giá trung bình ở Chợ B chỉ cao hơn Chợ A khoảng 0,64 nghìn đồng (4%).
# Biểu đồ cắt trục làm chênh lệch nhỏ trông rất lớn.
