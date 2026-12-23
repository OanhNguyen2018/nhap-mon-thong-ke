# ===================================================
# Mô-đun 1 - Bài 1: Thống kê là gì? Dữ liệu và biến
# Mục tiêu: Làm quen RStudio, dùng R như máy tính, tạo biến và vector
# Dữ liệu: gõ trực tiếp (dữ liệu giả lập)
# ===================================================

# 1. R là một chiếc máy tính ----
2 + 3          # [1] 5
10 / 4         # [1] 2.5   (R dùng dấu chấm cho số thập phân)
3^2            # [1] 9
sqrt(16)       # [1] 4

# 2. Lưu một giá trị vào tên (đối tượng) ----
# Dấu <- nghĩa là "gán": lưu con số vào một cái tên để dùng lại
diem_toan <- 8.5
diem_van  <- 7
(diem_toan + diem_van) / 2   # [1] 7.75

# 3. Vector: một dãy giá trị của cùng một biến ----
# Điểm Toán của 5 bạn trong nhóm (dữ liệu giả lập)
scores <- c(8.5, 6, 7.25, 9, 5.5)
scores          # [1] 8.50 6.00 7.25 9.00 5.50
length(scores)  # [1] 5   (có 5 đơn vị quan sát)
sum(scores)     # [1] 36.25

# 4. Biến định lượng và biến định tính ----
# Biến định lượng: con số, có thể cộng trừ (điểm, chiều cao, giờ ngủ)
# Biến định tính: nhóm / loại (giới tính, phương tiện đến trường)
transport <- c("Xe đạp", "Xe buýt", "Xe đạp", "Bố mẹ đưa", "Đi bộ")
class(scores)     # [1] "numeric"    -> định lượng
class(transport)  # [1] "character"  -> định tính

# 5. Diễn giải ----
# Nhóm 5 bạn có tổng điểm Toán là 36,25.
# "scores" là biến định lượng, "transport" là biến định tính.
