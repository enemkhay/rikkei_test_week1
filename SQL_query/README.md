# Giới thiệu
Dự án phân tích dữ liệu bán hàng ngành thời trang trên sàn TMĐT, với mục tiêu khám phá các yếu tố ảnh hưởng đến doanh thu và tỷ lệ bán: khuyến mãi, pay_later, logistics, thương hiệu, review, seller, và marketing media.

# Bối cảnh
*ModaVerse* được thành lập năm 2015, là một sàn TMĐT thời trang đang trên đà phát triển. *ModaVerse* tập trung chủ yếu vào nhóm khách hàng hoặc hộ gia đình thuộc tầng lớp trung lưu bận rộn sống tại thành phố lớn như TP.HCM – Hà Nội. Đối tượng khách hàng này hạn chế về mặt thời gian và tìm kiếm sự tiện lợi, đơn giản trong trải nghiệm mua sắm của họ.
Bạn là chuyên viên Phân tích Dữ liệu tại *ModaVerse*. Ban Giám đốc nhận thấy rằng chiến lược kinh doanh hiện tại không còn hiệu quả. Họ muốn hiểu rõ các yếu tố thúc đẩy doanh số có sự khác biệt như thế nào giữa các danh mục sản phẩm khác nhau (ví dụ: giày nam, túi nữ, phụ kiện).
Nhiệm vụ của bạn là sử dụng các bộ dữ liệu được phân chia theo danh mục để thực hiện một phân tích toàn diện. Mục tiêu là tìm ra các insight đặc thù cho từng nhóm sản phẩm và xây dựng một mô hình dự đoán doanh số tổng thể, từ đó đề xuất các chiến lược kinh doanh được cá nhân hóa cho từng ngành hàng.

# Công cụ sử dụng
- **SQL & PostgreSQL**: truy vấn dữ liệu.  
- **Visual Studio Code**: phát triển & chạy query.  
- **Git & GitHub**: quản lý phiên bản & chia sẻ kết quả.  

# Câu hỏi nghiên cứu
1. Danh mục nào đóng vai trò “gà đẻ trứng vàng”?  
2. Pay_later, discount có tác động như thế nào đến tỷ lệ bán?  
3. Logistics và thương hiệu ảnh hưởng ra sao đến hiệu quả kinh doanh?  
4. Review của khách hàng có thể thay thế giảm giá không?  

# The Analysis

### 1. Doanh thu theo danh mục
- **Backpacks dẫn đầu** (~29 tỷ), gấp đôi men_shoes → rõ ràng là “gà đẻ trứng vàng”.  
- Doanh thu tập trung: top 3 (Backpacks, Men_shoes, Fashion).  
- **Nam > Nữ**: men_shoes & men_bags vượt trội women_shoes & women_bags.  

### 2. Pay_later
- **Backpacks hưởng lợi**: 44.3% → 57.5%.  
- **Fashion tăng nhẹ**: 47.5% → 49.5%.  
- **Bags & Shoes giảm mạnh**: men_bags, women_bags, men_shoes, women_shoes đều giảm tỷ lệ bán khi có pay_later.  

### 3. Discount
- High_discount luôn cải thiện bán hàng:  
  - Backpacks: 44.8% → 75.2%.  
  - Men_shoes: 49.0% → 68.8%.  
  - Fashion: 45.4% → 67.7%.  
- Ngoại lệ: **Women_shoes**, giảm giá cao nhưng chỉ tăng nhẹ (52.6% → 57.0%).  

### 4. Logistics
- **Tiki_delivery vượt trội**: rating >4.0, tỷ lệ bán ~90–100%.  
- **Dropship trung bình**: rating thấp, bán chỉ ~40–53%.  
- **Seller_delivery thất bại**: rating gần 0, tỷ lệ bán <20%.  

### 5. Marketing media
- **Video tăng tỷ lệ bán 20–30%**, đặc biệt khi kết hợp với 5+ ảnh.  
- Nếu chỉ tăng ảnh mà không có video → hiệu quả thấp.  

### 6. Thương hiệu (Branded vs Non-branded)
- Branded luôn thắng Non-branded ở cả giá và tỷ lệ bán:  
  - Backpacks: 68.6% vs 43.1%.  
  - Women_bags: 50.8% vs 35.0%.  
- Dù giá cao gấp 3–5 lần, branded vẫn bán tốt → niềm tin thương hiệu là yếu tố quyết định.  

### 7. Seller
- Official store đạt tỷ lệ bán >90%, thậm chí 100%.  
- Shop nhỏ/lẻ đăng nhiều sản phẩm nhưng tỷ lệ bán <10–15%.  

### 8. Review
- **0 review = gần như không bán** (~0.5–1 sp).  
- **1–5 review → tăng gấp 10 lần** so với 0 review.  
- **21–100 review → trung bình vài trăm đơn**.  
- **100+ review → bùng nổ hàng nghìn đơn**, không cần discount vẫn bán chạy.  

# Conclusion

Từ dữ liệu phân tích và đặc tính của thị trường TMĐT, có thể rút ra các kết luận chính:

1. **Sản phẩm đã tạo được niềm tin trên thị trường**  
   - Có thương hiệu (branded), review nhiều (21+), logistics tốt (Tiki_delivery).  
   - Tỷ lệ bán rất cao (90–100%), doanh thu tập trung mạnh ở backpacks, men_shoes, fashion.  
   - Không cần giảm giá nhiều vẫn bán tốt; discount chỉ là yếu tố bổ trợ.  
   👉 Đây là nhóm “gà đẻ trứng vàng”, cần tập trung duy trì chất lượng, thương hiệu và đầu tư vào logistics để tối ưu hóa lợi nhuận. 

2. **Sản phẩm chưa tạo được niềm tin**  
   - Non-branded, ít review (0–5), logistics yếu (dropship, seller_delivery).  
   - Tỷ lệ bán thấp (<40%), ngay cả khi giảm giá mạnh.  
   - Pay Later hoặc high_discount chỉ tạo hiệu ứng ngắn hạn, không bền vững.  
   👉 Đây là nhóm rủi ro, cần chiến lược riêng: cần marketing hiệu quả, giảm giá để kích cầu mua tăng lượng review. 

**Tóm lại:** Khuyến mãi và Pay Later chỉ có tác dụng kích cầu sản phẩm tăng sản lượng đầu ra.Cần marketing hiệu quả để khách hàng biết đến sản phẩm. Sau đấy xây dựng niềm tin (thương hiệu + review + logistics) là yếu tố quyết định thành công lâu dài.

