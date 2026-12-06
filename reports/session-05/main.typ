#import "config.typ": *
#import "circuits.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.35em)
  #align(center)[Bài tập củng cố buổi 5]

  Môn học: Tín hiệu và hệ thống #h(1fr) Lớp: 25DTV_DKD2

  Sinh viên: Lương Hải Long #h(1fr) MSSV: 22207056

  Giảng viên: ThS. Trần Xuân Tân
]

= Câu 1. Điện trở tương đương của bốn điện trở song song

Bốn điện trở có cùng hiệu điện thế $UU$. Dòng qua nhánh $kk$ là $II_kk = UU/RR_kk$ với $kk = 1, 2, 3, 4$. Cộng dòng qua bốn nhánh, ta được
$
  UU/RR_(eqr) = II_1 + II_2 + II_3 + II_4 = UU/RR_1 + UU/RR_2 + UU/RR_3 + UU/RR_4.
$
Với $UU != 0$, chia hai vế cho $UU$ rồi quy đồng mẫu số, ta có
$
  1/RR_(eqr) & = 1/RR_1 + 1/RR_2 + 1/RR_3 + 1/RR_4 \
  & = frac(RR_2 RR_3 RR_4 + RR_1 RR_3 RR_4 + RR_1 RR_2 RR_4 + RR_1 RR_2 RR_3, RR_1 RR_2 RR_3 RR_4).
$
Suy ra
$
  RR_(eqr) = frac(RR_1 RR_2 RR_3 RR_4, RR_2 RR_3 RR_4 + RR_1 RR_3 RR_4 + RR_1 RR_2 RR_4 + RR_1 RR_2 RR_3).
$

= Câu 2. Tính các điện thế $VV_1$, $VV_2$, $VV_3$

#figure(
  circuit-two(),
  caption: [Mạch chia áp. Mũi tên $II$ hướng từ nút 15 V về nút chuẩn.],
  supplement: [Hình],
)

Điện trở tương đương của bốn điện trở nối tiếp là $RR_(eqr) = (2 + 3 + 4 + 6) ohm = 15 ohm$.
Chọn đầu nối đất làm nút chuẩn. Điện thế tại mỗi nút bằng điện áp trên phần điện trở từ nút đó đến nút chuẩn. Áp dụng định lý phân áp, ta được
$
  VV_1 & = 15 unitv times frac((3 + 4 + 6) ohm, 15 ohm) = 13 unitv, \
  VV_2 & = 15 unitv times frac((4 + 6) ohm, 15 ohm) = 10 unitv, \
  VV_3 & = 15 unitv times frac(6 ohm, 15 ohm) = 6 unitv.
$

#pagebreak()

= Câu 3. Dòng điện qua các điện trở $2 ohm$, $3 ohm$, $5 ohm$

#figure(
  circuit-three(),
  caption: [Mạch phân dòng. Mũi tên $II_1$, $II_2$, $II_3$ chỉ chiều dòng qua từng nhánh.],
  supplement: [Hình],
)

Chọn nút dưới làm nút chuẩn và gọi $VV$ là điện thế nút trên. Với $RR_1 = 2 ohm$, $RR_2 = 3 ohm$ và $RR_3 = 5 ohm$, điện trở tương đương là
$
  RR_(eqr) = frac(RR_1 RR_2 RR_3, RR_1 RR_2 + RR_2 RR_3 + RR_3 RR_1) = 30/31 ohm.
$
Từ $VV = II RR_(eqr)$ và $II_kk = VV/RR_kk$, ta có $II_kk = II (RR_(eqr)/RR_kk)$. Thay $II = 10 unita$ và rút gọn, ta được
$
  II_1 & = frac(10 times (3 times 5), 6 + 15 + 10) unita = 150/31 unita approx #text("4,8387") unita, \
  II_2 & = frac(10 times (2 times 5), 6 + 15 + 10) unita = 100/31 unita approx #text("3,2258") unita, \
  II_3 & = frac(10 times (2 times 3), 6 + 15 + 10) unita = 60/31 unita approx #text("1,9355") unita.
$
Ba dòng đều hướng xuống và có tổng bằng $10 unita$.

= Câu 4. Áp dụng định luật Kirchhoff về nút điện

#figure(
  circuit-four(),
  caption: [Mạch ba nhánh với nút chuẩn B. Mũi tên trên từng nhánh chỉ chiều dòng điện quy ước đi vào nút A.],
  supplement: [Hình],
)

Chọn $VV_bb = 0 unitv$ và gọi $VV_aa$ là điện thế nút A. Ba cực dương có điện thế $12 unitv$, $5 unitv$ và $7 unitv$. Áp dụng định luật Kirchhoff tại A, ta được
$
  II_1 + II_2 + II_3 & = 0, \
  frac(12 unitv - VV_aa, 1 ohm) + frac(5 unitv - VV_aa, 1 ohm) + frac(7 unitv - VV_aa, 1 ohm) & = 0, \
  3 VV_aa & = 24 unitv, quad VV_aa = 8 unitv.
$
Thay $VV_aa$ vào các biểu thức dòng điện, ta được
$
  II_1 = frac((12 - 8) unitv, 1 ohm) = 4 unita, quad
  II_2 = frac((5 - 8) unitv, 1 ohm) = -3 unita, quad
  II_3 = frac((7 - 8) unitv, 1 ohm) = -1 unita.
$
Dòng qua $RR_1$ hướng lên. Dòng qua $RR_2$, $RR_3$ hướng xuống, lần lượt là $3 unita$ và $1 unita$.

#pagebreak()

= Câu 5. Tỉ số điện áp của mạch khuếch đại thuật toán

#figure(
  circuit-five(),
  caption: [Mạch khuếch đại thuật toán lý tưởng. Mũi tên $II_kk$ chỉ chiều dòng quy ước qua nhánh có tổng dẫn $YY_kk$.],
  supplement: [Hình],
)

Gọi $VV_1$, $VV_2$ là điện thế tại nút 1 và nút 2, $VV_ii$ là điện áp vào và $VV_oo$ là điện áp ra, đều đo so với đất. Do mạch có hồi tiếp âm và bộ khuếch đại thuật toán làm việc trong miền tuyến tính, ta có
$
  VV_(+) = VV_(-), quad ii_(+) = ii_(-) = 0.
$
Đầu vào không đảo nối đất nên $VV_(+) = 0$, do đó $VV_2 = VV_(-) = 0$.
Dòng qua một nhánh bằng tổng dẫn nhân với hiệu điện thế theo chiều dòng đã chọn.
$
  II_1 & = YY_1(VV_ii - VV_1), quad II_2 = YY_2 VV_1, quad II_3 = YY_3 VV_1, \
  II_4 & = YY_4(VV_oo - VV_1), quad II_5 = YY_5 VV_oo.
$

Tại nút 1, dòng $II_1$, $II_4$ đi vào và dòng $II_2$, $II_3$ đi ra.
#math.equation(
  block: true,
  numbering: "(1)",
  $
    II_1 - II_2 - II_3 + II_4 & = 0, \
      YY_1 VV_ii + YY_4 VV_oo & = (YY_1 + YY_2 + YY_3 + YY_4) VV_1.
  $,
) <nut-mot>

Tại nút 2, dòng vào đầu đảo bằng không.
#math.equation(
  block: true,
  numbering: "(1)",
  $
               II_3 + II_5 & = 0, \
    YY_3 VV_1 + YY_5 VV_oo & = 0.
  $,
) <nut-hai>

Nhân #link(<nut-mot>)[(1)] với $YY_3$ rồi thay $YY_3 VV_1 = -YY_5 VV_oo$ từ #link(<nut-hai>)[(2)].
$
  YY_1 YY_3 VV_ii + YY_3 YY_4 VV_oo & = -YY_5(YY_1 + YY_2 + YY_3 + YY_4) VV_oo, \
  lr([YY_3 YY_4 + YY_5(YY_1 + YY_2 + YY_3 + YY_4)]) VV_oo & = -YY_1 YY_3 VV_ii.
$
Với mẫu số khác không, tỉ số điện áp là
$
  frac(VV_oo, VV_ii) = -frac(YY_1 YY_3, YY_3 YY_4 + YY_5(YY_1 + YY_2 + YY_3 + YY_4)).
$

