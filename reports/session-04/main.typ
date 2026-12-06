#import "config.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.25em)
  TÍN HIỆU VÀ HỆ THỐNG – BÀI TẬP CỦNG CỐ BUỔI 4

  Sinh viên: Lương Hải Long #h(0.8cm) MSSV: 22207056

  Lớp: 25DTV_DKD2 #h(0.6cm) Giảng viên: ThS. TRẦN XUÂN TÂN
]

= Câu 1. Quan hệ giữa phép chập và phép nhân

Với các tín hiệu bằng không khi $tt < 0$:
$
  ff_1(tt) ast ff_2(tt) = integral_0^tt ff_1(tt - tau) ff_2(tau) dd tau,
$
$ LL[ff_1(tt) ast ff_2(tt)] = FF_1(ss) FF_2(ss). $
Chọn c: nhân trong miền thời gian tương ứng với chập trong miền tần số. Ở d, từ “bằng với” cần được hiểu là “tương ứng qua phép biến đổi” thì phát biểu mới đúng.

= Câu 2. Tìm tín hiệu lối ra

Cho hàm số chuyển và tín hiệu lối vào:
$ HH(ss) = frac((RR CC)^2, (3 RR CC ss + 1)(RR CC ss + 1)). $
#figure(pulse(), caption: [Tín hiệu lối vào.], supplement: [Hình])

Với $RR > 0$, $CC > 0$ và hệ ở trạng thái nghỉ ban đầu:
$
  vv_ii (tt) &= 2 uu(tt) - 2 uu(tt - 2), \
  VV_ii (ss) &= frac(2, ss) - frac(2 ee^(-2 ss), ss) = frac(2(1 - ee^(-2 ss)), ss).
$
Suy ra:
$
  VV_oo (ss) &= HH(ss) VV_ii (ss) \
  &= frac(2(RR CC)^2(1 - ee^(-2 ss)), ss(3 RR CC ss + 1)(RR CC ss + 1)) \
  &= GG(ss) - ee^(-2 ss) GG(ss),
$
trong đó:
$ GG(ss) = frac(2(RR CC)^2, ss(3 RR CC ss + 1)(RR CC ss + 1)). $

#pagebreak()
Phân tích thành các phân thức đơn:
$
  GG(ss) &= frac(2, 3 ss (ss + frac(1, 3 RR CC))(ss + frac(1, RR CC))) \
  &= aa/ss + frac(bb, ss + frac(1, 3 RR CC)) + frac(ddcoef, ss + frac(1, RR CC)).
$
Quy đồng mẫu số:
$
  2/3 = aa (ss + frac(1, 3 RR CC))(ss + frac(1, RR CC)) \
  + bb ss (ss + frac(1, RR CC)) + ddcoef ss (ss + frac(1, 3 RR CC)).
$
Lần lượt thay các nghiệm của mẫu số:
$
  ss = 0: &quad 2/3 = frac(aa, 3(RR CC)^2) => aa = 2(RR CC)^2; \
  ss = -frac(1, 3 RR CC): &quad 2/3 = bb lr((-frac(1, 3 RR CC))) lr((frac(2, 3 RR CC))) \
  &quad => bb = -3(RR CC)^2; \
  ss = -frac(1, RR CC): &quad 2/3 = ddcoef lr((-frac(1, RR CC))) lr((-frac(2, 3 RR CC))) \
  &quad => ddcoef = (RR CC)^2.
$
Do đó:
$
  GG(ss) = frac(2(RR CC)^2, ss) - frac(3(RR CC)^2, ss + frac(1, 3 RR CC)) + frac((RR CC)^2, ss + frac(1, RR CC)).
$
Dùng $uu(tt) ↔ 1/ss$ và $ee^(-aval tt) uu(tt) ↔ 1/(ss + aval)$:
$
  gg(tt) = LL^(-1)[GG(ss)] \
  = (RR CC)^2 lr([2 - 3 ee^(-frac(tt, 3 RR CC)) + ee^(-frac(tt, RR CC))]) uu(tt).
$
Áp dụng tính chất dịch gốc thời gian:
$
  LL^(-1)[ee^(-2 ss) GG(ss)] = gg(tt - 2).
$
Vậy tín hiệu lối ra là:
$
  vv_oo (tt) &= gg(tt) - gg(tt - 2) \
  &= (RR CC)^2 lr([2 - 3 ee^(-frac(tt, 3 RR CC)) + ee^(-frac(tt, RR CC))]) uu(tt) \
  &quad - (RR CC)^2 lr([2 - 3 ee^(-frac(tt - 2, 3 RR CC)) + ee^(-frac(tt - 2, RR CC))]) uu(tt - 2).
$
Kiểm tra: $gg(0) = (RR CC)^2(2 - 3 + 1) = 0$, nên $vv_oo (tt)$ liên tục tại $tt = 0$ và $tt = 2$; đồng thời $vv_oo (tt) -> 0$ khi $tt -> infinity$.

#pagebreak()
= Câu 3. Quy ước đối với nguồn điện thế

#figure(
  voltage-source(),
  caption: [Chiều dòng điện và cực tính của nguồn.],
  supplement: [Hình],
)

Dòng điện đi vào cực dương, đi ra cực âm: nguồn được xét theo quy ước sức phản điện. Theo chiều dòng điện, độ giảm điện thế là $+VV$. Chọn d: Sức phản điện $+VV$.

= Câu 4. Số nút điện và số nhánh

#figure(
  circuit(),
  caption: [Mạch điện với các nút A, B, C, D, E, F, G.],
  supplement: [Hình],
)

Nút điện là nơi gặp nhau của từ ba nhánh trở lên; các điểm nối bằng dây dẫn lý tưởng thuộc cùng một nút. Theo Hình 3, có 7 nút điện: A, B, C, D, E, F, G.

Mỗi nhánh nối hai nút, gồm các phần tử nối tiếp có cùng dòng điện. Các nhánh được nhóm theo hai nút đầu cuối như sau:

#block[
  A–D: R5–C6; V1–R8 (2 nhánh).

  A–B: R1–C1; B–C: C2; B–E: I1 (3 nhánh).

  D–E: R3; E–F: C3; D–F: I2 (3 nhánh).

  C–F: R2; R4–C4 (2 nhánh).

  F–G: R7; R9; D–G: R6–C5 (3 nhánh).
]

Vậy mạch có 7 nút điện và 13 nhánh. Kiểm tra theo số nhánh gặp tại từng nút:
$ 3 + 3 + 3 + 5 + 3 + 6 + 3 = 26 = 2 times 13. $
