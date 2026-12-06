#import "config.typ": *
#import "facts.typ": facts
#show: style

#rect(width: 100%, height: 100%, stroke: 2.4pt + ink, inset: 7pt)[
  #rect(width: 100%, height: 100%, stroke: 0.75pt + ink, inset: 15pt)[
    #set par(
      justify: false,
      leading: 0.65em,
      spacing: 0.7em,
      first-line-indent: 0pt,
    )
    #align(center)[
      *ĐẠI HỌC QUỐC GIA THÀNH PHỐ HỒ CHÍ MINH*
      #v(0.25cm)
      *#meta.university*
      #v(0.25cm)
      *#meta.faculty*
      #v(0.65cm)
      #line(length: 6cm, stroke: rule)
      #v(1.55cm)
      *BÀI TẬP CỦNG CỐ BUỔI 2*
      #v(0.75cm)
      *HỌC PHẦN: TÍN HIỆU VÀ HỆ THỐNG*
      #v(0.40cm)
      *Lớp: #meta.class*
      #v(0.70cm)
      #line(length: 6cm, stroke: rule)
      #v(1.0cm)
      Giảng viên phụ trách
      #v(0.20cm)
      *#meta.lecturer*
      #v(0.85cm)
      Sinh viên thực hiện
      #v(0.20cm)
      *#meta.student*
      #v(0.20cm)
      Mã số sinh viên: *#meta.id*
      #v(0.90cm)
      *Nội dung*
      #v(0.20cm)
      Câu 1: Chứng minh tính tuyến tính
      #v(0.15cm)
      Câu 2: Xét tính nhân quả
      #v(1fr)
      Thành phố Hồ Chí Minh, tháng 10 năm 2026
    ]
  ]
]
#pagebreak()
#set page(
  header: align(right)[Tín hiệu và hệ thống · 25DTV_DKD2],
  footer: context [#set par(first-line-indent: 0pt)
    #meta.student · #meta.id #h(1fr) #counter(page).display()],
)

= Câu 1. Chứng minh hệ thống tuyến tính

*Đề bài.* Cho hệ thống có quan hệ vào – ra như Hình 1. Chứng minh hệ thống là tuyến tính.

#figure(
  system-diagram(),
  caption: [Sơ đồ hệ thống câu 1, biểu diễn lại theo đề bài.],
  supplement: [Hình],
)

#step[Bước 1. Viết quan hệ vào – ra và điều kiện xét]
Với tín hiệu vào $xx(tt)$ khả vi, đầu ra của hệ thống là:
$ yy(tt) = 3 frac(dd xx(tt), dd tt) + 5 xx(tt). $ <q1-law>
Theo nguyên lý xếp chồng, cần chứng minh: nếu $xx_1(tt)$ và $xx_2(tt)$ cho các đầu ra $yy_1(tt)$ và $yy_2(tt)$, thì đầu vào $aa xx_1(tt) + bb xx_2(tt)$ cho đầu ra $aa yy_1(tt) + bb yy_2(tt)$, với $aa, bb$ là các hằng số tùy ý.

#step[Bước 2. Xác định hai đầu ra riêng rẽ]
Áp dụng cùng quan hệ vào – ra cho từng tín hiệu:
$
  yy_1(tt) & = 3 frac(dd xx_1(tt), dd tt) + 5 xx_1(tt), \
  yy_2(tt) & = 3 frac(dd xx_2(tt), dd tt) + 5 xx_2(tt).
$ <q1-separate>

#step[Bước 3. Tính đầu ra ứng với tổ hợp tuyến tính]
Đặt $xx(tt) = aa xx_1(tt) + bb xx_2(tt)$. Dùng quy tắc đạo hàm của tổng và của tích với hằng số:
$
  yy(tt) & = 3 frac(dd [aa xx_1(tt) + bb xx_2(tt)], dd tt)
           + 5 [aa xx_1(tt) + bb xx_2(tt)] \
         & = 3 aa frac(dd xx_1(tt), dd tt) + 3 bb frac(dd xx_2(tt), dd tt)
           + 5 aa xx_1(tt) + 5 bb xx_2(tt) \
         & = aa [3 frac(dd xx_1(tt), dd tt) + 5 xx_1(tt)]
           + bb [3 frac(dd xx_2(tt), dd tt) + 5 xx_2(tt)] \
         & = aa yy_1(tt) + bb yy_2(tt).
$ <q1-proof>

#answer[*Kết luận.* Hệ thống thỏa mãn nguyên lý xếp chồng, nên là *hệ thống tuyến tính* trên tập tín hiệu khả vi.]
Với $aa = bb = 1$, kết quả cho tính cộng; với $bb = 0$, kết quả cho tính đồng nhất. Ngoài ra, $xx(tt) = 0$ cho $yy(tt) = 0$, phù hợp với kết luận trên.

#pagebreak()
= Câu 2. Xét tính nhân quả của hệ phương trình vi phân

*Đề bài.* Cho hệ thống được mô tả bởi phương trình sau; $xx(tt)$ là tín hiệu vào, $yy(tt)$ là tín hiệu ra. Hệ thống nhân quả hay phi nhân quả? Tại sao?
$
  2 frac(dd^3 yy, dd tt^3) + 3 frac(dd^2 yy, dd tt^2)
  + 4 frac(dd yy, dd tt) + yy
  &= 3 frac(dd^4 xx, dd tt^4) + 2 frac(dd^3 xx, dd tt^3) \
  &quad + 4 frac(dd^2 xx, dd tt^2) + 2 frac(dd xx, dd tt) + 3 xx.
$ <q2-law>
Các hàm $xx$, $yy$ trong phương trình đều được lấy tại thời điểm $tt$. Giả sử $xx(tt)$ có đạo hàm liên tục đến bậc 4 để phương trình có nghĩa theo cách hiểu thông thường.

#step[Bước 1. Nêu tiêu chuẩn nhân quả và điều kiện đầu]
Theo định nghĩa trong bài giảng, hệ thống nhân quả khi đầu ra tại $tt_0$ chỉ phụ thuộc đầu vào ở các thời điểm $tt <= tt_0$. Để xét phương trình vi phân bậc 3 theo một bài toán giá trị đầu, cần cho trước ba giá trị:
$ yy(tt_initial), quad yy'(tt_initial), quad yy''(tt_initial). $ <q2-initial>
Ở đây $tt_initial$ là thời điểm đầu. Các điều kiện đầu được giữ cố định, không phụ thuộc đầu vào tương lai. Trạng thái nghỉ ban đầu là trường hợp cả ba giá trị đều bằng 0. Đề bài chưa nêu các điều kiện này; lời giải dưới đây xét cách hiểu bài toán giá trị đầu.

#step[Bước 2. Kiểm tra các đạo hàm có cần đầu vào tương lai không]
Với tín hiệu khả vi, đạo hàm tại $tt_0$ có thể được xác định bằng giới hạn từ phía quá khứ:
$
  xx'(tt_0) = lim_(eps -> 0^+) frac(xx(tt_0) - xx(tt_0 - eps), eps).
$ <q2-left-derivative>
Trong biểu thức này, $tt_0 - eps < tt_0$. Khi các đạo hàm đến bậc 4 tồn tại và liên tục, có thể áp dụng lập luận trên liên tiếp cho các đạo hàm. Vì vậy, các đạo hàm của $xx$ trong đề không tự động đòi hỏi biết giá trị $xx(tt)$ với $tt > tt_0$.

#step[Bước 3. Viết lại phương trình theo đạo hàm cao nhất của đầu ra]
Đặt vế phải là $ff(tt)$. Khi đó:
$
        ff(tt) & = 3 xx^((4))(tt) + 2 xx^((3))(tt)
                 + 4 xx''(tt) + 2 xx'(tt) + 3 xx(tt), \
  yy^((3))(tt) & = 1/2 [ff(tt) - 3 yy''(tt) - 4 yy'(tt) - yy(tt)].
$ <q2-normal>
Với các điều kiện đầu đã cho, nghiệm được xác định theo thời gian từ $tt_initial$. Tác động $ff(tt)$ chỉ sử dụng tín hiệu vào và các đạo hàm của nó tại thời điểm đang xét. Bước tiếp theo kiểm tra chặt chẽ bằng hai đầu vào có cùng quá khứ.

#pagebreak()
= Câu 2 (tiếp). Kiểm chứng và kết luận

#step[Bước 4. So sánh hai đầu vào giống nhau đến thời điểm đang xét]
Xét hai đầu vào đủ trơn và thỏa mãn:
$ xx_1(tau) = xx_2(tau), quad every tau <= tt_0. $ <q2-same-past>
Do hai hàm trùng nhau trên quá khứ và các đạo hàm liên tục, các đạo hàm đến bậc 4 cũng trùng nhau đến $tt_0$. Suy ra $ff_1(tt) = ff_2(tt)$ trên đoạn $[tt_initial, tt_0]$.

Gọi $yy_1(tt)$, $yy_2(tt)$ là hai đầu ra ứng với *cùng ba điều kiện đầu*. Đặt $ww(tt) = yy_1(tt) - yy_2(tt)$ và trừ hai phương trình:
$ 2 ww^((3))(tt) + 3 ww''(tt) + 4 ww'(tt) + ww(tt) = 0, $ <q2-difference>
$ ww(tt_initial) = ww'(tt_initial) = ww''(tt_initial) = 0. $ <q2-zero-initial>
Phương trình vi phân tuyến tính thuần nhất với các điều kiện đầu bằng 0 có nghiệm duy nhất là $ww(tt) = 0$. Do đó:
$ yy_1(tt) = yy_2(tt), quad tt_initial <= tt <= tt_0. $ <q2-same-output>
Hai đầu vào giống nhau đến hiện tại tạo ra cùng đầu ra đến hiện tại, dù chúng có thể khác nhau sau $tt_0$. Đây chính là điều kiện nhân quả.

#answer[
  *Kết luận theo định nghĩa trong bài giảng.* Với đầu vào đủ trơn và các điều kiện đầu cho trước, độc lập với đầu vào tương lai, phương trình xác định một *hệ thống nhân quả* trong bài toán giá trị đầu.

  *Giới hạn của dữ kiện đề.* Nếu chỉ cho phương trình mà chưa quy định điều kiện đầu hoặc cách chọn nghiệm, chưa thể xác định duy nhất quan hệ vào – ra để kết luận vô điều kiện về tính nhân quả.
]

#step[Bước 5. Phân biệt tính nhân quả và khả năng thực hiện vật lý]
Bậc đạo hàm cao nhất của đầu vào là $4$, của đầu ra là $3$. Với trạng thái nghỉ ban đầu và tín hiệu vào bằng 0 trước thời điểm đầu, biến đổi Laplace cho biểu thức hàm truyền:
$
  HH(ss) = frac(YY(ss), XX(ss)) =
  frac(3 ss^4 + 2 ss^3 + 4 ss^2 + 2 ss + 3, 2 ss^3 + 3 ss^2 + 4 ss + 1).
$ <q2-transfer>
Tử số có bậc cao hơn mẫu số. Điều này cho thấy mô hình chứa phép vi phân lý tưởng, không thực hiện chính xác bằng một hệ hữu hạn chiều chỉ gồm các khối tích phân và khuếch đại. Tuy nhiên, đó là vấn đề *khả năng thực hiện vật lý*; không phải bằng chứng rằng đầu ra cần đầu vào tương lai theo định nghĩa nhân quả đã dùng ở trên.

Vì vậy, không dùng riêng nhận xét “bậc đầu vào lớn hơn bậc đầu ra” để thay cho việc kiểm tra sự phụ thuộc vào tương lai. Nếu áp dụng tiêu chí bậc cho mô hình mạch thực hiện được, cần nêu rõ phạm vi đó và không đồng nhất nó với kết luận của bài toán giá trị đầu.
