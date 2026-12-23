# ===================================================
# Mô-đun 1 - Bài 3: Bảng tần số và tỉ lệ
# Mục tiêu: Tóm tắt một biến định tính bằng tần số và tần suất
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Bảng tần số: mỗi nhóm có bao nhiêu bạn? ----
transport_count <- table(survey$phuong_tien)
transport_count
#   Bố mẹ đưa     Xe buýt      Xe đạp Xe máy điện
#           9          10           9          12

# 2. Tần suất (tỉ lệ): chia tần số cho tổng số bạn ----
prop.table(transport_count)
round(prop.table(transport_count) * 100, 1)   # đổi sang phần trăm
#   Bố mẹ đưa     Xe buýt      Xe đạp Xe máy điện
#        22.5        25.0        22.5        30.0

# 3. Sắp xếp từ nhiều đến ít ----
sort(transport_count, decreasing = TRUE)

# 4. Kiểm tra: tổng tần số = số học sinh ----
sum(transport_count)   # [1] 40

# 5. Bảng hai chiều: giới tính và phương tiện ----
table(survey$gioi_tinh, survey$phuong_tien)

# 5b. Hình dung: biểu đồ cột (sẽ học kỹ ở M2) ----
barplot(sort(transport_count, decreasing = TRUE),
        col = c("#1C9C8C", "#F08A24", "#4678C8", "#825AB4"),
        main = "Phương tiện đến trường (dữ liệu giả lập)",
        ylab = "Số học sinh")

# 6. Diễn giải ----
# Xe máy điện là phương tiện phổ biến nhất: 12/40 bạn, tức 30%.
