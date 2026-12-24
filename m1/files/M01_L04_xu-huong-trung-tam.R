# ===================================================
# Mô-đun 1 - Bài 4: Đo xu hướng trung tâm
# Mục tiêu: Tính số trung bình, trung vị, mốt; thấy ảnh hưởng của giá trị ngoại lai
# Dữ liệu: class_survey.csv (dữ liệu giả lập)
# ===================================================

survey <- read.csv("class_survey.csv")

# 1. Số trung bình và trung vị của điểm Toán ----
mean(survey$diem_toan)     # [1] 6.58125
median(survey$diem_toan)   # [1] 6.625

# 2. Tính trung vị "bằng tay" trên 5 số ----
small <- c(7, 5.5, 9, 6, 8)
sort(small)       # [1] 5.5 6.0 7.0 8.0 9.0  -> số ở giữa là 7
median(small)     # [1] 7

# 3. Mốt: giá trị xuất hiện nhiều nhất ----
# R không có hàm mốt sẵn, nên ta dùng bảng tần số
sleep_count <- table(survey$gio_ngu)
sleep_count
names(which.max(sleep_count))   # [1] "7.5"   -> nhiều bạn ngủ 7,5 giờ nhất (9 bạn)

# 4. Giá trị ngoại lai: tiền tiêu vặt (nghìn đồng/tuần) ----
mean(survey$tien_tieu_vat)     # [1] 149.5
median(survey$tien_tieu_vat)   # [1] 130
max(survey$tien_tieu_vat)      # [1] 1000  (bạn HS17)
stripchart(survey$tien_tieu_vat, method = "stack", pch = 19,
           main = "Tiền tiêu vặt mỗi tuần (dữ liệu giả lập)",
           xlab = "Nghìn đồng")
# Vẽ thêm hai đường: trung bình (cam) và trung vị (đứt nét)
abline(v = mean(survey$tien_tieu_vat), col = "orange", lwd = 3)
abline(v = median(survey$tien_tieu_vat), lty = 2, lwd = 3)
legend("topright", legend = c("Trung bình", "Trung vị"),
       col = c("orange", "black"), lty = c(1, 2), lwd = 3)

# 5. Bỏ giá trị ngoại lai thì sao? ----
pocket_no_outlier <- survey$tien_tieu_vat[survey$tien_tieu_vat < 1000]
mean(pocket_no_outlier)     # [1] 127.6923
median(pocket_no_outlier)   # [1] 130

# 5b. Thử nghiệm: đổi tiền của HS17, xem trung bình "chạy" đi đâu ----
pocket <- survey$tien_tieu_vat   # tạo một bản sao để thử, không sửa dữ liệu gốc
pocket[17] <- 200
mean(pocket); median(pocket)     # [1] 129.5   [1] 130
pocket[17] <- 500
mean(pocket); median(pocket)     # [1] 137     [1] 130
pocket[17] <- 1000
mean(pocket); median(pocket)     # [1] 149.5   [1] 130
# Trung bình tăng dần theo HS17, trung vị đứng yên ở 130.

# 6. Diễn giải ----
# Một bạn có 1.000 nghìn đồng kéo số trung bình lên gần 22 nghìn,
# còn trung vị không đổi. Khi có giá trị ngoại lai, trung vị mô tả "bạn điển hình" tốt hơn.
