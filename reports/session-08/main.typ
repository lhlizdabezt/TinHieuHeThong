#import "format.typ": *
#import "figures.typ": input-wave, rc-ladder, switching-circuit

#show: assignment

#block(width: 100%, below: 0.48em)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[
    #text(15pt, weight: "bold")[Bài tập củng cố buổi 8] \
    Tín hiệu và hệ thống
  ]
  Lương Hải Long · Lớp 25DTV\_DKD2 \
  Giảng viên ThS. Trần Xuân Tân
]

= Câu 1

Ở vị trí $0$, khóa $kk$ nối nguồn $vv_1 = 4 thin volt$ vào mạch đã xác lập. Tại $tt = 0$, khóa chuyển sang vị trí $2$ để nối nguồn $vv_2 = 6 thin volt$. Với $rr_1 = rr_2 = rr_3 = 1 thin ohm$ và $cc = 1 thin farad$, tìm các dòng điện tại $tt = 0^+$.

#figure(
  switching-circuit,
  kind: image,
  alt: "Nguồn V1 và V2 lần lượt nối tới các tiếp điểm 0 và 2. Tiếp điểm động 1 nối tới R1, rồi tới nút A. R2 nối từ A xuống nút chuẩn. R3 nối từ A tới bản trên của tụ C, bản dưới nối với nút chuẩn.",
  caption: [Mạch chuyển nguồn. Nét liền chỉ vị trí $0$, nét đứt chỉ vị trí $2$ của khóa $kk$.],
) <mach-k>

Khi mạch xác lập ở $tt = 0^-$, tụ hở mạch nên dòng qua $rr_3$ bằng $0$. Dùng công thức phân áp tại nút A để tính điện áp trên tụ.
$
  vi_("C")(0^-) = vi_("A")(0^-)
  = frac(rr_2, rr_1 + rr_2) vv_1
  = frac(1, 1 + 1) (4 thin volt)
  = 2 thin volt.
$

Điện áp hai đầu tụ liên tục nên $vi_("C")(0^+) = vi_("C")(0^-) = 2 thin volt$. Đặt $vi_"A" = vi_("A")(0^+)$. Với các chiều $il_1$, $il_2$ và $il_3$ trong @mach-k, định luật Kirchhoff tại nút A cho
$
  il_1(0^+) &= il_2(0^+) + il_3(0^+), \
  frac(vv_2 - vi_"A", rr_1) &= frac(vi_"A", rr_2) + frac(vi_"A" - vi_("C")(0^+), rr_3), \
  6 thin volt - vi_"A" &= vi_"A" + (vi_"A" - 2 thin volt), \
  3 vi_"A" &= 8 thin volt, quad vi_"A" = frac(8, 3) thin volt.
$

Các dòng qua điện trở và tụ theo chiều mũi tên là
$
  il_1(0^+) &= frac(vv_2 - vi_"A", rr_1) = frac(10, 3) thin ampere, \
  il_2(0^+) &= frac(vi_"A", rr_2) = frac(8, 3) thin ampere, \
  il_3(0^+) &= il_("C")(0^+) = frac(vi_"A" - vi_("C")(0^+), rr_3) = frac(2, 3) thin ampere.
$

Nhánh $vv_1$ hở nên dòng bằng $0$. Dòng do nguồn $vv_2$ cấp bằng $il_1(0^+)$.

#pagebreak()

= Câu 2

#figure(
  rc-ladder,
  kind: image,
  alt: "Mạch RC có R1 nối từ ngõ vào tới nút A. Tại A, R2 nối xuống nút chuẩn. R3 nối A với ngõ ra. Tụ C mắc giữa ngõ ra và nút chuẩn. Dòng i3 hướng từ A sang ngõ ra.",
  caption: [Mạch RC. Điện áp ra $vi_("o")(tt)$ đo từ bản trên của tụ đến nút chuẩn.],
) <mach-rc>

== a) Hàm số chuyển $hh(ss)$

Với $vi_("C")(0^-) = 0$, tụ có trở kháng $1/(ss cc)$ trong miền Laplace. Với điện áp nút $vv_("A")(ss)$ và chiều dòng ở @mach-rc, định luật Ôm và định luật Kirchhoff cho
$
  ii_3(ss) &= ss cc vv_("o")(ss),
  quad vv_("A")(ss) = vv_("o")(ss) + rr_3 ii_3(ss) = (1 + ss cc rr_3) vv_("o")(ss), \
  frac(vv_("i")(ss) - vv_("A")(ss), rr_1) &= frac(vv_("A")(ss), rr_2) + ii_3(ss), \
  vv_("i")(ss) &= [(1 + frac(rr_1, rr_2))(1 + ss cc rr_3) + ss cc rr_1] vv_("o")(ss), \
  hh(ss) &= frac(vv_("o")(ss), vv_("i")(ss))
  = frac(rr_2, rr_1 + rr_2 + ss cc (rr_1 rr_2 + rr_1 rr_3 + rr_2 rr_3)).
$

== b) Điện áp ra $vi_("o")(tt)$

#figure(
  input-wave,
  kind: image,
  alt: "Điện áp vào bằng 0 trước t bằng 0, bằng 2 từ t bằng 0 đến t bằng 1, bằng 1 từ t bằng 1 đến t bằng 3, rồi bằng 0. Mốc 5 nằm trên đoạn bằng 0.",
  caption: [Điện áp vào $vi_("i")(tt)$ đổi mức tại $tt = 0$, $tt = 1$ và $tt = 3$.],
) <xung-vao>

Cho $rr_1 = rr_2 = rr_3 = rr$. Gọi $uu(tt)$ là hàm nấc đơn vị và $tc$ là hằng số thời gian.
$
  hh(ss) &= frac(rr, 2 rr + 3 ss cc rr^2) = frac(1, 2 + 3 rr cc ss) = frac(1, 2(1 + tc ss)), quad tc = frac(3 rr cc, 2), \
  vi_("i")(tt) &= 2 uu(tt) - uu(tt - 1) - uu(tt - 3),
  quad vv_("i")(ss) = frac(2 - ee^(-ss) - ee^(-3 ss), ss).
$

Nhân $vv_("i")(ss)$ với $hh(ss)$ rồi tách phân thức.
$
  vv_("o")(ss) = vv_("i")(ss) hh(ss) = frac(2 - ee^(-ss) - ee^(-3 ss), 2)
  (frac(1, ss) - frac(1, ss + 1\/tc)).
$

Biến đổi Laplace ngược của $1\/ss$ và $1\/(ss + 1\/tc)$ lần lượt là $uu(tt)$ và $ee^(-tt\/tc) uu(tt)$. Dịch gốc thời gian cho hai số hạng trễ, ta được
$
  vi_("o")(tt) & = (1 - ee^(-tt\/tc)) uu(tt)
                 - frac(1, 2) (1 - ee^(-(tt - 1)\/tc)) uu(tt - 1) \
               & - frac(1, 2) (1 - ee^(-(tt - 3)\/tc)) uu(tt - 3).
$

Điện áp ra liên tục tại các mốc đổi mức và tiến về $0$ khi $tt -> infinity$.
