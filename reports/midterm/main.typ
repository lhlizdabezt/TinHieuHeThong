#set document(
  title: "Bài thi giữa kỳ Tín hiệu và hệ thống",
  author: "Lương Hải Long",
)
#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 2cm),
  footer: context align(right, counter(page).display()),
)
#set text(
  font: "Times New Roman",
  size: 13pt,
  lang: "vi",
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)
#set par(
  justify: true,
  leading: 0.50em,
  spacing: 0.55em,
  first-line-indent: (amount: 1.25cm, all: true),
)
#show heading: set text(size: 13pt, weight: "bold")
#show math.equation: set text(font: "Cambria Math")
#show math.equation.where(block: true): set block(above: 0.45em, below: 0.55em)
#set figure(gap: 0.32em, numbering: "1")
#set figure.caption(separator: [: ])
#show figure.caption: caption => [
  #set par(first-line-indent: 0pt, justify: true)
  #context text(size: 10.8pt)[
    #strong[#caption.supplement #caption.counter.display(
        caption.numbering,
      )]#caption.separator#caption.body
  ]
  #v(0.10cm)
]

#let roman(body) = text(font: "Times New Roman", body)
#let volt = $thin #roman[V]$
#let amp = $thin #roman[A]$
#let ohm = $thin #roman[Ω]$
#let L = math.cal("L")

// SVG draws the lines. Typst places the labels as selectable text.
#let diagram(height, alt, paths, labels) = block(
  width: 460pt,
  height: height * 1pt,
)[
  #image(
    bytes(
      "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 460 "
        + str(height)
        + "'>"
        + paths
        + "</svg>",
    ),
    format: "svg",
    width: 460pt,
    alt: alt,
  )
  #for (x, y, body) in labels {
    place(top + left, dx: x * 1pt, dy: y * 1pt, text(11.5pt, body))
  }
]
#let plot-in = diagram(
  139,
  "Đồ thị hàm bậc thang bằng 4 từ 0 đến 1, bằng 2 từ 1 đến 3 và bằng 0 ngoài hai khoảng đó.",
  "<path d='M12 112H431m-6-4 6 4-6 4 M82 123V10m-4 6 4-6 4 6' fill='none' stroke='#444' stroke-width='.85'/>
   <path d='M82 72H139V112 M253 72V112' fill='none' stroke='#777' stroke-width='.65' stroke-dasharray='3 2'/>
   <path d='M25 112H82V32H139V72H253V112H416' fill='none' stroke='#151515' stroke-width='1.7'/>",
  (
    (437, 105, $t$),
    (92, 9, $v_i (t)$),
    (65, 115, $0$),
    (135, 117, $1$),
    (249, 117, $3$),
    (65, 64, $2$),
    (65, 24, $4$),
  ),
)

#let step-response(t) = if t <= 0 { 0.0 } else {
  1.0 / 3 - calc.exp(-t) / 2 + calc.exp(-3 * t) / 6
}
#let output-path = (
  range(321)
    .map(i => {
      let t = i / 40.0
      let y = (
        4 * step-response(t)
          - 2 * step-response(t - 1)
          - 2 * step-response(t - 3)
      )
      str(62 + 44 * t) + " " + str(calc.round(142 - 115 * y, digits: 3))
    })
    .join(" ")
)
#let plot-out = diagram(
  170,
  "Đáp ứng liên tục từ 0, tăng lên dưới 1 và tiến dần về 0 sau khi lối vào tắt tại t bằng 3.",
  "<path d='M16 142H432m-6-4 6 4-6 4 M62 153V10m-4 6 4-6 4 6' fill='none' stroke='#444' stroke-width='.85'/>
   <path d='M62 27H414 M62 84.5H414 M106 142V31 M194 142V31' fill='none' stroke='#999' stroke-width='.65' stroke-dasharray='3 3'/>
   <path d='M62 27h-4 M62 84.5h-4 M106 142v4 M194 142v4 M414 142v4' fill='none' stroke='#444' stroke-width='.85'/>
   <polyline points='21 142 "
    + output-path
    + "' fill='none' stroke='#151515' stroke-width='1.6'/>",
  (
    (438, 134, $t$),
    (72, 6, $v_o (t)$),
    (48, 145, $0$),
    (102, 149, $1$),
    (190, 149, $3$),
    (410, 149, $8$),
    (34, 76, $0","5$),
    (47, 19, $1$),
  ),
)

#let circuit = diagram(
  180,
  "Mạch ba nhánh giữa A và B. Nhánh trái gồm R₁, V₁ dương ở trên, R₂. Nhánh giữa gồm V₃ dương ở dưới và R₃. Nhánh phải gồm R₄, V₂ dương ở dưới và R₅.",
  "<g stroke='#202020' stroke-width='1.15' fill='none' stroke-linejoin='round'>
   <path d='M31 71V34H99l4-4 6 8 6-8 6 8 6-8 6 8 4-4H326l4-4 6 8 6-8 6 8 6-8 6 8 4-4H429V71
            M31 107V148H99l4-4 6 8 6-8 6 8 6-8 6 8 4-4H326l4-4 6 8 6-8 6 8 6-8 6 8 4-4H429V107
            M230 34V55m0 36v14l-4 4 8 5-8 5 8 5-8 5 4 4v15'/>
   <circle cx='31' cy='89' r='18'/><circle cx='230' cy='73' r='18'/><circle cx='429' cy='89' r='18'/>

   <path d='M27 82h8m-4-4v8 M27 96h8 M226 66h8 M226 80h8m-4-4v8 M425 82h8 M425 96h8m-4-4v8'/>
   <path d='M52 49H88m-6-4 6 4-6 4 M374 49H410m-6-4 6 4-6 4 M204 65V106m-4-6 4 6 4-6'/>
   </g>
   <g fill='#202020'><circle cx='230' cy='34' r='2.5'/><circle cx='230' cy='148' r='2.5'/></g>",
  (
    (111, 10, $R_1$),
    (338, 10, $R_4$),
    (111, 154, $R_2$),
    (338, 154, $R_5$),
    (53, 80, $V_1$),
    (253, 65, $V_3$),
    (391, 80, $V_2$),
    (244, 111, $R_3$),
    (224, 10, $A$),
    (215, 154, $B (0 #volt)$),
    (62, 53, $I_"tr"$),
    (183, 75, $I_"g"$),
    (384, 53, $I_"ph"$),
  ),
)

#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center, text(14pt, weight: "bold")[BÀI THI GIỮA KỲ])
  #v(0.35em)
  Môn học Tín hiệu và hệ thống \
  Lương Hải Long (MSSV 22207056), lớp 25DTV_DKD2 \
  Giảng viên ThS. Trần Xuân Tân
]

= Câu 1. Tìm tín hiệu lối ra

Hệ thống có hàm số chuyển $H(s)=1/(s^2+4s+3)$ và tín hiệu lối vào $v_i (t)=s(t)$ như Hình 1. Xét hệ ở trạng thái nghỉ trước khi có tín hiệu vào.

#figure(
  plot-in,
  kind: image,
  supplement: [Hình],
  caption: [Tín hiệu lối vào $v_i (t)$. Biên độ đổi tại $t=0$, $t=1$ và $t=3$.],
)

Gọi $u(t)$ là hàm bước đơn vị. Tại ba thời điểm trên, độ thay đổi biên độ lần lượt là $4$, $-2$ và $-2$. Do đó
$ v_i (t) = 4u(t)-2u(t-1)-2u(t-3). $

Áp dụng tính chất dịch thời gian $#L{u(t-a)} = e^(-a s)/s$ với $a>=0$, ta được
$ V_i (s) = frac(4-2e^(-s)-2e^(-3s), s). $

Gọi $V_o (s)$ là biến đổi Laplace của $v_o (t)$. Từ $V_o (s)=H(s)V_i (s)$ và $s^2+4s+3=(s+1)(s+3)$, suy ra
$ V_o (s)= (4-2e^(-s)-2e^(-3s)) G(s), quad G(s)=frac(1, s(s+1)(s+3)). $

Phân tích $G(s)$ thành phân thức đơn giản
$ G(s)=frac(A, s)+frac(B, s+1)+frac(C, s+3). $
$ 1 = A(s+1)(s+3)+B s(s+3)+C s(s+1). $

Thế lần lượt $s=0$, $s=-1$ và $s=-3$ vào đẳng thức trên
$
  A=frac(1, 1 dot 3)=frac(1, 3), quad
  B=frac(1, (-1) dot 2)=-frac(1, 2), quad
  C=frac(1, (-3) dot (-2))=frac(1, 6).
$

#pagebreak()

Lấy biến đổi Laplace ngược của $G(s)$, ta được đáp ứng bước của hệ thống
$ g(t) = (frac(1, 3)-frac(1, 2)e^(-t)+frac(1, 6)e^(-3t))u(t). $

Hai thừa số $e^(-s)$ và $e^(-3s)$ tương ứng với dịch phải $g(t)$ lần lượt $1$ và $3$ đơn vị thời gian. Suy ra
$ v_o (t) = 4g(t)-2g(t-1)-2g(t-3), $
hay
$
  v_o (t) & = (frac(4, 3)-2e^(-t)+frac(2, 3)e^(-3t))u(t) \
          & quad -(frac(2, 3)-e^(-(t-1))+frac(1, 3)e^(-3(t-1)))u(t-1) \
          & quad -(frac(2, 3)-e^(-(t-3))+frac(1, 3)e^(-3(t-3)))u(t-3).
$

Do $g(0)=0$, tín hiệu lối ra liên tục tại $t=0$, $t=1$ và $t=3$. Khi $t>=3$, các hạng hằng triệt tiêu, còn các hạng mũ tắt dần. Vì vậy $v_o (t) arrow.r 0$ khi $t arrow.r infinity$.

#figure(
  plot-out,
  kind: image,
  supplement: [Hình],
  caption: [Tín hiệu lối ra $v_o (t)$. Hai đường đứng nét đứt đánh dấu các thời điểm $t=1$ và $t=3$.],
)

#pagebreak()

= Câu 2. Tính dòng điện qua các điện trở

Mạch có $V_1=10 #volt$, $V_2=15 #volt$, $V_3=20 #volt$, $R_1=R_3=R_5=2 #ohm$ và $R_2=R_4=4 #ohm$. Chọn $B$ làm nút chuẩn, $V_B=0 #volt$.

#figure(
  circuit,
  kind: image,
  supplement: [Hình],
  caption: [Sơ đồ mạch. Các mũi tên chỉ chiều quy ước của dòng nhánh trái $I_"tr"$, nhánh giữa $I_"g"$ và nhánh phải $I_"ph"$.],
)

Dòng $I_"tr"$ đi từ $B$ đến $A$, còn $I_"g"$ và $I_"ph"$ đi từ $A$ đến $B$. Theo chiều các dòng đã chọn, khi đi qua mỗi nguồn ta đi từ cực âm sang cực dương. Viết hiệu điện thế giữa hai nút cho từng nhánh
$
  V_A & = V_1-(R_1+R_2)I_"tr", \
  V_A & = R_3 I_"g"-V_3, \
  V_A & = (R_4+R_5)I_"ph"-V_2.
$

Áp dụng định luật Kirchhoff về nút điện tại $A$
$
  I_"tr"=I_"g"+I_"ph"
  quad arrow.r quad
  frac(V_1-V_A, R_1+R_2) = frac(V_A+V_3, R_3)+frac(V_A+V_2, R_4+R_5).
$
$
  frac(10-V_A, 6)=frac(V_A+20, 2)+frac(V_A+15, 6)
  quad arrow.r quad
  10-V_A = 4V_A+75.
$
$ V_A = -13 #volt. $

Thay $V_A$ vào các biểu thức dòng nhánh
$
  I_"tr"=frac(10-(-13), 6)#amp=frac(23, 6)#amp, quad
  I_"g"=frac(-13+20, 2)#amp=frac(7, 2)#amp, quad
  I_"ph"=frac(-13+15, 6)#amp=frac(1, 3)#amp.
$

Cả ba giá trị đều dương nên chiều dòng điện thực trùng với chiều mũi tên. Cường độ và chiều dòng qua từng điện trở là
$
  I_(R_1)=I_(R_2) & =frac(23, 6)#amp approx 3","833#amp
                    quad (R_1 #roman[sang phải], R_2 #roman[sang trái]), \
          I_(R_3) & =frac(7, 2)#amp = 3","5#amp quad (#roman[từ trên xuống]), \
  I_(R_4)=I_(R_5) & =frac(1, 3)#amp approx 0","333#amp
                    quad (R_4 #roman[sang phải], R_5 #roman[sang trái]).
$

