#import "format.typ": *
#import "circuits.typ": *
#show: assignment-style

#align(center)[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.28em)
  #text(14pt, weight: "bold")[Bài tập củng cố buổi 7]

  Tín hiệu và hệ thống (lớp #text("25DTV_DKD2"))

  Lương Hải Long (MSSV 22207056)

  Giảng viên ThS. Trần Xuân Tân
]

= Câu 1. Cách tính điện áp ra

#figure(
  ladder(),
  caption: [Mạch dùng cho Câu 1 và Câu 2. $vv_"dc"$ và $vv_"o"$ được đo so với nút chuẩn $0 thin volt$.],
) <fig-ladder>

Chọn *b*. Tách nhánh $rr_3$ nối tiếp $rr_4$ khỏi nút A để quy đổi phần mạch gồm $vv_"dc"$, $rr_1$ và $rr_2$ thành nguồn Thévenin. Nối lại tải rồi dùng định lý phân áp trên $rr_4$ để tính $vv_"o"$.

Khi tải còn nối, nhánh dưới tại A có điện trở $rr_2 parres (rr_3 + rr_4)$. Phân áp chỉ với $rr_1$ và $rr_2$ cho điện áp hở mạch tại A.

= Câu 2. Biểu thức điện áp ra

Trong @fig-ladder, khi hở nhánh tải, phân áp trên $rr_2$ cho $vv_"Th"$. Khi nối tắt nguồn $vv_"dc"$, $rr_1$ và $rr_2$ mắc song song nhìn từ A về nút chuẩn #cited(1), #cited(2).
$
  vv_"Th" &= vv_"dc" frac(rr_2, rr_1+rr_2), quad
  rr_"Th" = rr_1 parres rr_2 = frac(rr_1 rr_2, rr_1+rr_2).
$

#figure(
  thevenin-circuit(),
  caption: [Mạch tương đương Thévenin tại A sau khi nối lại tải. Mũi tên $ii$ chỉ chiều dòng qua $rr_3$ và $rr_4$.],
) <fig-thevenin>

Áp dụng phân áp cho ba điện trở nối tiếp trong @fig-thevenin, rồi thay $vv_"Th"$ và $rr_"Th"$.
$
  vv_"o" &= vv_"Th" frac(rr_4, rr_"Th"+rr_3+rr_4) \
         &= vv_"dc" frac(rr_2, rr_1+rr_2)
             frac(rr_4, frac(rr_1 rr_2, rr_1+rr_2)+rr_3+rr_4) \
         &= frac(vv_"dc" rr_2 rr_4, rr_1 rr_2 + (rr_1+rr_2)(rr_3+rr_4)).
$

#pagebreak()

= Câu 3. Dòng điện qua $rr_4$

#figure(
  parallel-sources(),
  caption: [Ba nhánh nguồn mắc song song với tải $rr_4$. Chọn B làm nút chuẩn, $ii_4$ hướng từ A xuống B.],
) <fig-parallel>

Mỗi nhánh Thévenin được thay bằng nguồn Norton $ii_kk=vv_kk/rr_kk$ song song với $rr_kk$. Các nguồn áp cùng cực tính nên ba nguồn dòng đều hướng từ B lên A #cited(2).
$
  ii_1 &= frac(12 thin volt, 1 thin ohm) = 12 thin amp, quad
  ii_2 = frac(7 thin volt, 1 thin ohm) = 7 thin amp, quad
  ii_3 = frac(5 thin volt, 1 thin ohm) = 5 thin amp.
$

Gộp ba nguồn dòng cùng chiều và ba điện trở mắc song song.
$
  ii_"N" &= ii_1 + ii_2 + ii_3 = (12+7+5) thin amp = 24 thin amp, \
  rr_"N" &= rr_1 parres rr_2 parres rr_3
         = frac(1, 1/rr_1 + 1/rr_2 + 1/rr_3)
         = frac(1, 3) thin ohm.
$

#figure(
  norton-circuit(),
  caption: [Mạch Norton nhìn từ hai đầu tải $rr_4$. Mũi tên trong nguồn chỉ chiều $ii_"N"$ hướng lên.],
) <fig-norton>

Phân dòng giữa $rr_"N"$ và $rr_4$ trong @fig-norton.
$
  ii_4 = ii_"N" frac(rr_"N", rr_"N"+rr_4)
      = (24 thin amp) frac(frac(1, 3), frac(1, 3)+1)
      = 6 thin amp quad ("từ A xuống B").
$

= Câu 4. Mô hình Laplace và phương trình lưới

#figure(
  switching-circuit(),
  caption: [Mạch chuyển mạch. Khóa $switchletter$ ở vị trí 1 ngay trước khi đóng và chuyển sang vị trí 2 tại $tt=0$.],
) <fig-switch>

Lấy các giá trị ban đầu tại $tt=0^(-)$ #cited(5). Quy ước dòng qua $ll_1$ từ trái sang phải, dòng qua $ll_3$ từ trên xuống và cực dương của hai điện áp tụ ở đầu trên.

#pagebreak()

Khi $switchletter$ đóng tại $tt=0$, điện áp đặt vào mạch là $vv uu(tt)$, có ảnh Laplace $frac(vv,ss)$. Lấy chiều dòng điện đi vào đầu dương của phần tử, ta có #cited(3)
$
  vv_("L")(ss) &= ss ll ii_("L")(ss) - ll il_("L")(0^(-)), quad
  vv_("C")(ss) = frac(ii_("C")(ss), ss cc) + frac(vc_("C")(0^(-)), ss).
$

Các nguồn áp nối tiếp do điều kiện ban đầu trong @fig-laplace có giá trị
$
  ee_(ll_1) &= ll_1 il_(ll_1)(0^(-)), &quad ee_(ll_3) &= ll_3 il_(ll_3)(0^(-)), \
  ee_(cc_2) &= frac(vc_(cc_2)(0^(-)), ss), &quad ee_(cc_3) &= frac(vc_(cc_3)(0^(-)), ss).
$

#figure(
  laplace-circuit(),
  caption: [Sơ đồ toán tử tại $tt=0^(+)$. Dấu cộng và trừ chỉ cực tính của nguồn áp. Mũi tên vòng chỉ chiều dòng lưới.],
) <fig-laplace>

Chọn $ii_1(ss)$ và $ii_2(ss)$ theo chiều kim đồng hồ #cited(4). Dòng qua nhánh chung $rr_2$–$cc_2$ theo chiều từ trên xuống là #box[$ii_1-ii_2$]. Ba trở kháng nhánh lần lượt là
$
  zz_1 = rr_1 + ss ll_1, quad
  zz_2 = rr_2 + frac(1, ss cc_2), quad
  zz_3 = frac(1, ss cc_3) + ss ll_3.
$

Viết định luật Kirchhoff về vòng điện cho từng lưới.
$
  zz_1 ii_1 + zz_2 (ii_1-ii_2) &= frac(vv, ss) + ee_(ll_1) - ee_(cc_2), \
  zz_2 (ii_2-ii_1) + zz_3 ii_2 &= ee_(cc_2) - ee_(cc_3) + ee_(ll_3).
$

Thu gọn theo $ii_1$, $ii_2$, được hệ $(zz)(ii)=(ee)$.
$
  matrix(zz_1+zz_2, -zz_2; -zz_2, zz_2+zz_3)
  thin matrix(ii_1(ss); ii_2(ss))
  =
  matrix(stretch: #(410%),
    frac(vv, ss)+ll_1 il_(ll_1)(0^(-))-frac(vc_(cc_2)(0^(-)), ss);
    frac(vc_(cc_2)(0^(-)), ss)-frac(vc_(cc_3)(0^(-)), ss)+ll_3 il_(ll_3)(0^(-))
  ).
$

Nếu khóa lý tưởng đã hở trong một khoảng trước $tt=0$, nhánh $rr_1$–$ll_1$ bị ngắt, nên $il_(ll_1)(0^(-))=0$ và $ee_(ll_1)=0$.

= Tài liệu tham khảo

#block[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.36em)
  \[1\] Bài 2. Các định luật về mạch, tr. 24. #metadata(none) <lecture-1> \
  \[2\] Bài 3. Các phương pháp phân giải mạch, tr. 9–11. #metadata(none) <lecture-2> \
  \[3\] Bài 4. Phân giải mạch trong miền thời gian, tr. 16–20. #metadata(none) <lecture-3> \
  \[4\] Phương pháp phân giải mạch điện, trang chiếu 1–3. #metadata(none) <lecture-4> \
  \[5\] Bài 3. Đáp ứng thời gian, trang chiếu 1. #metadata(none) <lecture-5>
]

