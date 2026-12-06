#import "config.typ": *
#import "circuits.typ": *
#show: style

#block[
  #set par(first-line-indent: 0pt, justify: false, spacing: 0.32em)
  TÍN HIỆU VÀ HỆ THỐNG – BÀI TẬP CỦNG CỐ BUỔI 6

  Sinh viên: Lương Hải Long #h(0.65cm) MSSV: 22207056

  Lớp: 25DTV_DKD2 #h(0.58cm) Giảng viên: ThS. TRẦN XUÂN TÂN

  Khoa Điện tử – Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM
]

= Câu 1. Phương pháp nút điện

#figure(
  node-circuit(),
  caption: [Mạch có nút A, nút B và nút chuẩn C. Mũi tên trong vòng tròn chỉ chiều nguồn dòng, mũi tên bên cạnh điện trở chỉ chiều quy ước của dòng qua điện trở.],
  supplement: [Hình],
) <fig-nut>

Chọn nút C làm nút chuẩn ($vv_cc = 0 unitv$). Theo chiều quy ước trên @fig-nut, $ii_(rr_1)$ và $ii_(rr_2)$ đi từ A đến C, $ii_(rr_3)$ đi từ A đến B, $ii_(rr_4)$ đi từ B đến C.

Viết định luật Kirchhoff tại A và B. Nguồn $ii_3$ đi vào A và đi ra B.
$
  "Nút A" quad ii_(rr_1) + ii_(rr_2) + ii_(rr_3) &= ii_1 + ii_2 + ii_3 = 9 unita, \
  "Nút B" quad ii_(rr_4) - ii_(rr_3) &= ii_4 - ii_3 = 1 unita.
$
Thay các dòng qua điện trở theo định luật Ohm.
$
  frac(vv_aa, 5 ohm) + frac(vv_aa, 5 ohm) + frac(vv_aa - vv_bb, 5 ohm) &= 9 unita, \
  frac(vv_bb, 5 ohm) + frac(vv_bb - vv_aa, 5 ohm) &= 1 unita.
$
Nhân hai vế với $5 ohm$. Rút $vv_bb$ từ phương trình nút A rồi thế vào phương trình nút B.
$
  3 vv_aa - vv_bb &= 45 unitv, quad -vv_aa + 2 vv_bb = 5 unitv, \
  vv_bb &= 3 vv_aa - 45 unitv, quad -vv_aa + 2 (3 vv_aa - 45 unitv) = 5 unitv, \
  5 vv_aa &= 95 unitv, quad vv_aa = 19 unitv, quad vv_bb = 12 unitv.
$
Thế điện thế nút vào biểu thức dòng điện qua từng điện trở.
$
  ii_(rr_1) = ii_(rr_2) & = frac(19 unitv, 5 ohm) = "3,8" unita, \
              ii_(rr_3) & = frac((19 - 12) unitv, 5 ohm) = "1,4" unita, \
              ii_(rr_4) & = frac(12 unitv, 5 ohm) = "2,4" unita.
$
Cả bốn giá trị đều dương nên các dòng điện có chiều như mũi tên trên @fig-nut.

#pagebreak()

= Câu 2. Phương pháp lưới điện

#figure(
  mesh-circuit(),
  caption: [Mạch ba lưới. Các mũi tên vòng chỉ chiều dòng lưới, mũi tên cạnh điện trở chỉ chiều quy ước của dòng nhánh. Dấu cộng và trừ chỉ cực tính của nguồn áp.],
  supplement: [Hình],
) <fig-luoi>

Chọn $jj_1$, $jj_2$, $jj_3$ theo chiều kim đồng hồ như @fig-luoi. Trên nhánh chung, dòng qua điện trở bằng hiệu hai dòng lưới theo chiều đã chọn.
$
  ii_(rr_1) & = jj_1, quad ii_(rr_2) = jj_1 - jj_2, \
  ii_(rr_3) & = jj_2 - jj_3, quad ii_(rr_4) = jj_2.
$
Viết định luật Kirchhoff về vòng điện cho ba lưới. Lấy dấu dương khi đi qua nguồn từ cực trừ đến cực cộng và dấu âm khi đi theo chiều ngược lại.
$
  "Lưới 1" quad 5 ohm jj_1 + 5 ohm (jj_1 - jj_2) &= (10 - 15) unitv, \
  "Lưới 2" quad 5 ohm (jj_2 - jj_1) + 5 ohm (jj_2 - jj_3) + 5 ohm jj_2 &= (15 - 25) unitv, \
  "Lưới 3" quad 5 ohm (jj_3 - jj_2) &= -20 unitv.
$
Chia hai vế của từng phương trình cho $5 ohm$.
$
          2 jj_1 - jj_2 & = -1 unita, \
  -jj_1 + 3 jj_2 - jj_3 & = -2 unita, \
            jj_3 - jj_2 & = -4 unita.
$
Thế $jj_3 = jj_2 - 4 unita$ vào phương trình lưới 2, được $-jj_1 + 2 jj_2 = -6 unita$. Cộng phương trình lưới 1 với hai lần phương trình vừa rút gọn, được
$
  3 jj_2 = -13 unita, quad jj_2 = -13/3 unita, quad
  jj_1 = frac(jj_2 - 1 unita, 2) = -8/3 unita, quad jj_3 = -25/3 unita.
$
Thế các dòng lưới vào biểu thức dòng qua các điện trở.
$
  ii_(rr_1) & = -8/3 unita, quad ii_(rr_2) = -8/3 unita + 13/3 unita = 5/3 unita, \
  ii_(rr_3) & = -13/3 unita + 25/3 unita = 4 unita, quad ii_(rr_4) = -13/3 unita.
$
Dòng qua $rr_1$ chạy từ phải sang trái, dòng qua $rr_4$ chạy từ dưới lên. Dòng qua $rr_2$ chạy từ trên xuống, dòng qua $rr_3$ chạy từ trái sang phải.
