#import "config.typ": *
#import "facts.typ": facts
#show: style

#rect(width: 100%, height: 100%, stroke: 2.4pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.75pt + ink, inset: 15pt)[
    #set par(justify: false, leading: 0.65em, spacing: 0.7em)
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH*
      #v(0.20cm)
      *#meta.university*
      #v(0.20cm)
      *#meta.faculty*
      #v(0.55cm)
      #line(length: 6cm, stroke: rule)
      #v(1.5cm)
      *BÀI TẬP CỦNG CỐ BUỔI 1*
      #v(0.65cm)
      *HỌC PHẦN: TÍN HIỆU VÀ HỆ THỐNG*
      #v(0.35cm)
      *Lớp: #meta.class*
      #v(0.65cm)
      #line(length: 6cm, stroke: rule)
      #v(1.0cm)
      Giảng viên phụ trách
      #v(0.15cm)
      *#meta.lecturer*
      #v(0.85cm)
      Sinh viên thực hiện
      #v(0.15cm)
      *#meta.student*
      #v(0.15cm)
      Mã số sinh viên: *#meta.id*
      #v(0.85cm)
      *Nội dung*
      #v(0.18cm)
      Câu 1: Giá trị trung bình và giá trị hiệu dụng
      #v(0.12cm)
      Câu 2: Biểu diễn tín hiệu bằng hàm bậc đơn vị
      #v(1fr)
      Thành phố Hồ Chí Minh, tháng 10 năm 2026
    ]
  ]
]
#pagebreak()
#set page(
  header: align(right)[Tín hiệu và hệ thống · 25DTV_DKD2],
  footer: context [#meta.student · #meta.id #h(1fr) #counter(page).display()],
)

= Câu 1. Giá trị trung bình và giá trị hiệu dụng

*Đề bài.* Cho tín hiệu $ss(tt)$ có dạng như hình, tính giá trị trung bình và giá trị hiệu dụng.

#align(center)[#graph-one()]
#align(center)[*Hình 1.* Tín hiệu tuần hoàn của câu 1, vẽ lại theo đề bài.]

#step[Bước 1. Xác định tín hiệu trong một chu kỳ]
Chọn một chu kỳ $0 <= tt < TT$ với $TT > 0$. Đọc từ đồ thị:
#eq(
  $
    ss(tt) = cases(2 & quad 0 <= tt < TT/2, -1 & quad TT/2 <= tt < TT), quad ss(tt + TT) = ss(tt).
  $,
)
Dùng ký hiệu $aa_tb$ và $aa_hd = aa_rms$ theo bài giảng.

#step[Bước 2. Tính giá trị trung bình]
Giá trị trung bình là tích phân có dấu trong một chu kỳ, chia cho chu kỳ. Tách tích phân tại $tt = TT/2$ rồi thay hai mức tín hiệu:
$
  aa_tb & = 1/TT integral_0^TT ss(tt) dd tt \
        & = 1/TT (integral_0^(TT/2) 2 dd tt + integral_(TT/2)^TT (-1) dd tt) \
        & = 1/TT (2 dot TT/2 - TT/2) = 1/2 = 0.5.
$

#step[Bước 3. Tính giá trị hiệu dụng]
Tính giá trị trung bình bình phương, sau đó lấy căn bậc hai không âm:
$
  aa_hd^2 &= 1/TT integral_0^TT ss^2 (tt) dd tt \
  &= 1/TT (integral_0^(TT/2) 2^2 dd tt + integral_(TT/2)^TT (-1)^2 dd tt) \
  &= 1/TT (4 dot TT/2 + 1 dot TT/2) = 5/2.
$
#answer[
  #eq($ aa_tb = 1/2 = 0.5, quad aa_hd = sqrt(5/2) approx 1.5811. $)
]
*Kiểm tra.* $aa_tb = (2 - 1)/2$ và $aa_hd^2 = (4 + 1)/2$ vì hai mức kéo dài như nhau. Điểm nhảy không ảnh hưởng tích phân. Kết quả giữ cùng đơn vị biên độ của $ss(tt)$.

#pagebreak()
= Câu 2. Viết biểu thức của tín hiệu

*Đề bài.* Viết biểu thức của $ss(tt)$ có dạng như hình.

#align(center)[#graph-two(facts.q2.levels, facts.q2.knots)]
#align(center)[*Hình 2.* Tín hiệu câu 2, vẽ lại theo các mốc của đề bài.]

#step[Bước 1. Đọc các mức tín hiệu theo từng khoảng]
Tín hiệu bằng $0$ trước $tt = -4$ và từ $tt = 3$ trở đi. Các đoạn còn lại được viết thành:
$
  ss(tt) = cases(
    0 & quad tt < -4,
    1 & quad -4 <= tt < -3,
    2 & quad -3 <= tt < -2,
    -2 & quad -2 <= tt < -1,
    -1 & quad -1 <= tt < 0,
    0 & quad 0 <= tt < 1,
    3 & quad 1 <= tt < 2,
    1 & quad 2 <= tt < 3,
    0 & quad tt >= 3.
  )
$

#step[Bước 2. Sử dụng hàm bậc đơn vị theo bài giảng]
Theo định nghĩa của thầy:
$ uu(tt) = cases(0 & quad tt < 0, 1 & quad tt >= 0). $
Suy ra $uu(tt - ab)$ bắt đầu nhận giá trị $1$ tại $tt = ab$. Với $ab < bb$, hiệu hai hàm bậc tạo một đoạn chỉ tồn tại trên $[ab, bb)$:
$
  uu(tt - ab) - uu(tt - bb) = cases(1 & quad ab <= tt < bb, 0 & quad outside).
$
*Quy ước tại điểm nhảy.* Hình đề không đánh dấu điểm kín hoặc điểm hở. Bài giải dùng $uu(0) = 1$ như bài giảng, nên tại mỗi mốc lấy giá trị của đoạn bên phải.

#step[Bước 3. Ghép các đoạn có biên độ khác không]
Nhân mỗi đoạn với đúng biên độ rồi cộng lại. Hai khoảng $0 <= tt < 1$ và $tt >= 3$ có biên độ bằng $0$, nên không cần thêm số hạng.
$
  ss(tt) & = [uu(tt + 4) - uu(tt + 3)] \
         & quad + 2 [uu(tt + 3) - uu(tt + 2)] \
         & quad - 2 [uu(tt + 2) - uu(tt + 1)] \
         & quad - [uu(tt + 1) - uu(tt)] \
         & quad + 3 [uu(tt - 1) - uu(tt - 2)] \
         & quad + [uu(tt - 2) - uu(tt - 3)].
$

#pagebreak()
= Câu 2. Thu gọn và kiểm tra biểu thức

#step[Bước 4. Thu gọn theo độ thay đổi tại mỗi mốc]
Gom các số hạng có cùng đối số của $uu$. Hệ số tại mỗi mốc bằng mức sau khi nhảy trừ mức trước khi nhảy. Ví dụ, tại $tt = -2$, hệ số là $-2 - 2 = -4$, còn tại $tt = 0$, hệ số là $0 - (-1) = 1$.
#table(
  columns: (1fr, 1fr, 1fr, 1.15fr),
  table.header([*Mốc thời gian*], [*Mức trước*], [*Mức sau*], [*Độ thay đổi*]),
  ..facts
    .q2
    .knots
    .enumerate()
    .map(((i, knot)) => (
      [$#knot$],
      [$#facts.q2.levels.at(i)$],
      [$#facts.q2.levels.at(i + 1)$],
      [$#facts.q2.jumps.at(i)$],
    ))
    .flatten(),
)

Vì mức ban đầu bằng $0$, biểu thức thu gọn là:
#answer[
  $
    ss(tt) & = uu(tt + 4) + uu(tt + 3) - 4 uu(tt + 2) \
           & quad + uu(tt + 1) + uu(tt) + 3 uu(tt - 1) \
           & quad - 2 uu(tt - 2) - uu(tt - 3).
  $
]

#step[Bước 5. Thế lại từng khoảng để kiểm tra]
Trước mốc $-4$, mọi hàm bậc đều bằng $0$. Khi đi qua từng mốc, cộng thêm hệ số tương ứng. Các mức tích lũy lần lượt là:
#eq($ 0, quad 1, quad 2, quad -2, quad -1, quad 0, quad 3, quad 1, quad 0. $)
Chẳng hạn, trên $-2 <= tt < -1$, chỉ ba hàm bậc đầu nhận giá trị $1$:
#eq($ ss(tt) = 1 + 1 - 4 = -2. $)
Trên $0 <= tt < 1$, có thêm hai hàm bậc được bật:
#eq($ ss(tt) = 1 + 1 - 4 + 1 + 1 = 0. $)
Từ $tt = 3$ trở đi, tất cả các hàm bậc đều bằng $1$:
#eq($ ss(tt) = 1 + 1 - 4 + 1 + 1 + 3 - 2 - 1 = 0. $)
Như vậy, biểu thức thu gọn tái tạo đủ các mức của Hình 2 và tương đương biểu thức ghép đoạn ở bước 3.
