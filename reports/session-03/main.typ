#import "config.typ": *
#show: style

#rect(width: 100%, height: 100%, stroke: 2.4pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.75pt + ink, inset: 15pt)[
    #set par(
      justify: false,
      first-line-indent: 0pt,
      leading: 0.65em,
      spacing: 0.7em,
    )
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH*
      #v(0.25cm)
      *TRƯỜNG ĐẠI HỌC KHOA HỌC TỰ NHIÊN*
      #v(0.25cm)
      *KHOA ĐIỆN TỬ - VIỄN THÔNG*
      #v(2.2cm)
      *BÀI TẬP CỦNG CỐ BUỔI 3*
      #v(0.80cm)
      *HỌC PHẦN: TÍN HIỆU VÀ HỆ THỐNG*
      #v(0.40cm)
      Lớp: *#meta.class*
      #v(1.4cm)
      Giảng viên phụ trách
      #v(0.20cm)
      *#meta.lecturer*
      #v(1.0cm)
      Sinh viên thực hiện
      #v(0.20cm)
      *#meta.student*
      #v(0.20cm)
      Mã số sinh viên: *#meta.id*
      #v(1fr)
      Thành phố Hồ Chí Minh, tháng 10 năm 2026
    ]
  ]
]
#pagebreak()
#set page(footer: context align(right)[#counter(page).display()])
#counter(page).update(1)

= Câu 1. Biến đổi Laplace của hàm bậc đơn vị trễ

Sử dụng định nghĩa, tìm biến đổi Laplace của $ff(tt) = uu(tt - 3)$.

*Giải.* Tín hiệu $uu(tt - 3)$ bằng 0 khi $tt < 3$ và bằng 1 khi $tt >= 3$. Theo định nghĩa biến đổi Laplace một phía trong bài giảng, với $ss$ thực:
$
  FF(ss) & = integral_0^infinity ff(tt) ee^(-ss tt) dd tt \
         & = integral_3^infinity ee^(-ss tt) dd tt \
         & = lim_(bb -> infinity) lr([-frac(ee^(-ss tt), ss)])_3^bb \
         & = lim_(bb -> infinity) frac(ee^(-3 ss) - ee^(-bb ss), ss).
$ <q1-integral>
Với $ss > 0$, ta có $lim_(bb -> infinity) ee^(-bb ss) = 0$. Do đó:
$ FF(ss) = frac(ee^(-3 ss), ss), quad ss > 0. $ <q1-result>

= Câu 2. Biến đổi Laplace của xung chữ nhật

Tìm biến đổi Laplace của tín hiệu $ss(tt)$ trong Hình 1.
#figure(
  pulse(),
  caption: [Tín hiệu câu 2, vẽ lại theo đề bài.],
  supplement: [Hình],
)

*Giải.* Từ đồ thị, tín hiệu có biên độ 1 trên khoảng $0 <= tt < 3$ và bằng 0 ngoài khoảng đó. Vì vậy:
$ ss(tt) = uu(tt) - uu(tt - 3). $ <q2-signal>
Dùng định nghĩa, với $ss != 0$:
$
  SS(ss) & = integral_0^infinity ss(tt) ee^(-ss tt) dd tt
           = integral_0^3 ee^(-ss tt) dd tt \
         & = lr([-frac(ee^(-ss tt), ss)])_0^3
           = frac(1 - ee^(-3 ss), ss).
$ <q2-integral>
Tại $ss = 0$, tính trực tiếp từ tích phân: $SS(0) = integral_0^3 1 dd tt = 3$. Kết quả là:
$
  SS(ss) = cases(frac(1 - ee^(-3 ss), ss) & quad ss != 0, 3 & quad ss = 0).
$ <q2-result>
Tích phân hội tụ với mọi $ss$ thực vì tín hiệu chỉ khác 0 trên một khoảng hữu hạn. Với $ss > 0$, cũng có thể kiểm tra bằng tính tuyến tính: $SS(ss) = 1/ss - ee^(-3 ss)/ss$.

#pagebreak()
= Câu 3. Tìm tín hiệu từ biến đổi Laplace

Tìm tín hiệu $ss(tt)$ biết:
$
  SS(ss) = 2/ss + frac(4 ee^(-2 ss), ss) + 3/(ss + 3) + frac(2 ee^(-4 ss), ss + 5).
$ <q3-given>

*Giải.* Dùng tính tuyến tính, các cặp biến đổi cơ bản và tính chất dịch gốc thời gian đã học. Xét tín hiệu bằng 0 trước $tt = 0$ và $ss > 0$:
$
  LL[uu(tt)] = 1/ss, quad
  LL[ee^(-aa tt) uu(tt)] = 1/(ss + aa).
$ <q3-basic>
Nếu $GG(ss) = LL[gg(tt)]$, tính chất dịch gốc cho:
$ LL[gg(tt - aa) uu(tt - aa)] = ee^(-aa ss) GG(ss), quad aa >= 0. $ <q3-shift>

Hai số hạng không có thừa số trễ được biến đổi ngược trực tiếp:
$
        LL^(-1)[2/ss] & = 2 uu(tt), \
  LL^(-1)[3/(ss + 3)] & = 3 ee^(-3 tt) uu(tt).
$ <q3-no-delay>

Với số hạng $4 ee^(-2 ss)/ss$, trước hết lấy biến đổi ngược của $4/ss$ là $4 uu(tt)$, rồi dịch trễ 2 đơn vị thời gian:
$ LL^(-1)[frac(4 ee^(-2 ss), ss)] = 4 uu(tt - 2). $ <q3-delay-step>

Với số hạng cuối, đặt $GG(ss) = 2/(ss + 5)$, suy ra $gg(tt) = 2 ee^(-5 tt)$ khi $tt >= 0$. Thừa số $ee^(-4 ss)$ tạo độ trễ 4, nên:
$
  LL^(-1)[frac(2 ee^(-4 ss), ss + 5)] = 2 ee^(-5 (tt - 4)) uu(tt - 4).
$ <q3-delay-exp>
Phải thay $tt$ bằng $tt - 4$ trong cả hàm mũ; thừa số $uu(tt - 4)$ làm thành phần này chỉ xuất hiện từ $tt = 4$.

Cộng bốn kết quả, ta được:
$
  ss(tt) & = 2 uu(tt) + 4 uu(tt - 2) + 3 ee^(-3 tt) uu(tt) \
         & quad + 2 ee^(-5 (tt - 4)) uu(tt - 4).
$ <q3-result>

Kiểm tra: biến đổi Laplace của bốn số hạng trên lần lượt là $2/ss$, $4 ee^(-2 ss)/ss$, $3/(ss + 3)$ và $2 ee^(-4 ss)/(ss + 5)$, đúng với biểu thức đề bài.

#pagebreak()
= Câu 4. Điện áp trên tụ điện sau khi đóng khóa

Cho mạch trong Hình 2. Trước $tt = 0$, khóa $KK$ mở và tụ không tích trữ năng lượng, $qq(0^-) = 0$. Tại $tt = 0$, khóa đóng. Dùng biến đổi Laplace tìm $VV_cc (tt)$ sau khi đóng khóa và giá trị ngay tại $tt = 0^+$.
#figure(
  circuit(),
  caption: [Mạch RC của câu 4 và chiều dòng điện nạp tụ.],
  supplement: [Hình],
)

*Giải.* Gọi $VV$ là điện áp nguồn một chiều, $qq(tt)$ là điện tích của tụ. Với $RR > 0$, $CC > 0$ và chiều dòng $ii(tt)$ như hình:
$
  ii(tt) = frac(dd qq(tt), dd tt), quad VV_cc (tt) = frac(qq(tt), CC).
$ <q4-constitutive>
Sau khi đóng khóa, áp dụng định luật Kirchhoff cho vòng mạch:
$
  VV = RR ii(tt) + VV_cc (tt)
  quad => quad RR frac(dd qq(tt), dd tt) + frac(qq(tt), CC) = VV.
$ <q4-kvl>

Đặt $QQ(ss) = LL[qq(tt)]$. Lấy biến đổi Laplace hai vế:
$ RR [ss QQ(ss) - qq(0^-)] + frac(QQ(ss), CC) = frac(VV, ss). $ <q4-laplace>
Vì $qq(0^-) = 0$, suy ra:
$
  (RR ss + 1/CC) QQ(ss) = VV/ss
  quad => quad QQ(ss) = frac(VV CC, ss (RR CC ss + 1)).
$ <q4-charge-transform>
Tách thành các phân thức đơn giản:
$ QQ(ss) = VV CC [1/ss - frac(1, ss + 1/(RR CC))]. $ <q4-partial>
Lấy biến đổi Laplace ngược theo các cặp biến đổi cơ bản:
$ qq(tt) = VV CC (1 - ee^(-tt/(RR CC))), quad tt >= 0. $ <q4-charge>
Vậy điện áp trên tụ sau khi đóng khóa là:
$
  VV_cc (tt) = frac(qq(tt), CC) = VV (1 - ee^(-tt/(RR CC))), quad tt >= 0.
$ <q4-result>
Ngay sau khi đóng khóa:
$ VV_cc (0^+) = VV (1 - ee^0) = 0. $ <q4-initial-result>
Khi $tt -> infinity$, $ee^(-tt/(RR CC)) -> 0$ nên $VV_cc (tt) -> VV$. Kết quả phù hợp với tụ ban đầu chưa tích điện và được nạp dần đến điện áp nguồn, với hằng số thời gian $RR CC$.
