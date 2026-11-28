# UTH Thesis Template

Mẫu LaTeX cho **tiểu luận học phần** và **luận văn / đề án tốt nghiệp thạc sĩ** tại Trường Đại học Giao thông Vận tải Thành phố Hồ Chí Minh (UTH).

> **Lưu ý:** đây là mẫu do học viên biên soạn, **không phải mẫu chính thức của trường**. Quy định trình bày có thể thay đổi theo thời gian và theo từng đơn vị đào tạo. Hãy đối chiếu với văn bản hiện hành và ý kiến giảng viên hướng dẫn trước khi nộp.

Các chương được tạo sẵn với **nội dung giả (lorem ipsum)**. Build lần đầu là thấy bố cục một quyển hoàn chỉnh, sau đó thay dần bằng nội dung của bạn.

## Bắt đầu nhanh

1. Bấm **Use this template** hoặc `git clone https://github.com/chungtv/UTH-Thesis-Template.git`
2. Mở `thongtin.tex`, điền thông tin và chọn loại tài liệu.
3. Biên dịch:

   ```bash
   latexmk main.tex
   ```

   Kết quả nằm ở `output/main.pdf`. Xóa file tạm bằng `latexmk -c main.tex`.

## Yêu cầu

- Bản phân phối TeX đầy đủ: [TeX Live](https://tug.org/texlive/), [MacTeX](https://tug.org/mactex/) hoặc [MiKTeX](https://miktex.org/).
- Trình biên dịch khuyến nghị là **LuaLaTeX** (đã cấu hình trong `.latexmkrc`).
- Font **Times New Roman** nếu máy có. Nếu không có, mẫu tự chuyển sang **TeX Gyre Termes** (tương đương Times, có sẵn trong TeX Live).

Mẫu đã được kiểm tra trên macOS với TeX Live 2026 bằng LuaLaTeX, XeLaTeX và pdfLaTeX. Windows, Linux, Texifier và Overleaf chưa được kiểm tra riêng, rất mong nhận phản hồi qua Issues.

### Trên Overleaf

Tải repo dạng ZIP, chọn **New Project → Upload Project**, rồi vào **Menu → Compiler** chọn **LuaLaTeX**. Nếu không hiện được PDF, hãy xóa file `.latexmkrc` (do file này đổi thư mục xuất sang `output/`).

### Trên Texifier, TeXstudio, VS Code

Chọn `main.tex` làm file chính và trình biên dịch LuaLaTeX hoặc XeLaTeX. Cần chạy cả BibTeX để có danh mục tài liệu tham khảo (`latexmk` tự làm việc này).

## Cấu trúc thư mục

| Đường dẫn | Nội dung | Có cần sửa? |
|---|---|---|
| `thongtin.tex` | Họ tên, đề tài, người hướng dẫn, loại tài liệu | **Có** |
| `chapters/` | Mở đầu, các chương, kết luận, phụ lục | **Có** |
| `references.bib` | Tài liệu tham khảo (đang là dữ liệu giả) | **Có** |
| `sessions/DanhMucTuVietTat.tex` | Danh mục từ viết tắt | **Có** |
| `sessions/LoiCamOn.tex` | Lời cảm ơn | **Có** |
| `main.tex` | Thứ tự các phần, bật/tắt phần tùy chọn | Khi cần |
| `sessions/` (còn lại) | Bìa, cam đoan, mục lục, danh mục... | Khi cần |
| `format.tex` | Quy cách trình bày | Hạn chế sửa |
| `picture/` | Hình ảnh | Thêm ảnh của bạn |

## Tiểu luận hay luận văn

Trong `thongtin.tex`, giữ **một** trong hai dòng:

```latex
\luanvanfalse      % Tiểu luận học phần
%\luanvantrue      % Luận văn / Đề án tốt nghiệp thạc sĩ
```

| Phần | Tiểu luận | Luận văn |
|---|---|---|
| Bìa | một bìa | bìa chính + bìa phụ |
| Lời cam đoan | không | có |
| Lời cảm ơn | tùy chọn | có |
| Thông tin hội đồng, tóm tắt | không | tùy chọn |

Phần tùy chọn được bật bằng cách bỏ dấu `%` trước dòng `\input` tương ứng trong `main.tex`. Với đề án tốt nghiệp, sửa thêm `\uthLoaiHinh` và `\uthTenGoi`.

## Viết nội dung

- Mỗi chương là một file trong `chapters/`. Thứ tự chương khai báo ở `sessions/NoiDungChinh.tex`.
- Dòng bắt đầu bằng `%` ở đầu mỗi mục là gợi ý nội dung, không hiện trong PDF. Thay `\lipsum[...]` bằng nội dung thật.
- Tên chương và tên mục chỉ mang tính tham khảo. Hãy đổi theo đề tài và yêu cầu của giảng viên hướng dẫn.
- Viết tên chương bằng **chữ in hoa** trong `\chapter{...}` để mục lục hiển thị đúng.
- Mở đầu và Kết luận dùng môi trường `chuongkhongso`: mục con đánh số 1., 2., 3.
- `chapters/huong-dan-latex.tex` minh họa cách chèn hình, bảng, công thức, định lý, thuật toán, mã nguồn, trích dẫn. **Bỏ chương này** khỏi bài bằng cách thêm `%` trước dòng `\input` của nó trong `sessions/NoiDungChinh.tex`.

Ghi nguồn dưới hình hoặc bảng:

```latex
\nguon{Tổng cục Thống kê (2021)}
```

## Tài liệu tham khảo (IEEE)

Thêm tài liệu vào `references.bib` (xuất từ Zotero, Mendeley, Google Scholar), rồi trích bằng `\cite{khóa}`. Danh mục được đánh số theo thứ tự trích dẫn và chỉ gồm tài liệu đã trích.

- **Tên người Việt, tên tổ chức:** bọc hai lớp ngoặc, ví dụ `author = {{Nguyễn Văn A} and {Trần Thị B}}`. Nếu không, BibTeX viết tắt tên và có thể cắt hỏng chữ có dấu như "Đ".
- **Giữ chữ hoa trong tiêu đề:** IEEEtran đổi tiêu đề bài báo sang chữ thường, nên cần bọc danh từ riêng: `{Việt Nam}`, `{ERP}`.
- Kiểu IEEE in chữ "and" giữa các tác giả, kể cả tài liệu tiếng Việt.

## Quy cách trình bày đã cài sẵn

- Giấy A4; lề trái 3 cm, phải 2 cm, trên và dưới 2,5 cm.
- Times New Roman cỡ 13, dãn dòng 1,5, không giãn đoạn.
- Chương: `CHƯƠNG 1. TÊN CHƯƠNG` (14, đậm, giữa). Mục `1.1.` đậm; `1.1.1.` nghiêng; cấp bốn `a.`
- Mục lục đến cấp ba.
- Hình, bảng, công thức, thuật toán đánh số theo chương. Tiêu đề bảng ở trên, tiêu đề hình ở dưới.
- Số trang giữa lề trên, bắt đầu từ Mở đầu. Bìa và các trang đầu không đánh số.
- Ba danh mục (từ viết tắt, bảng, hình) không đưa vào mục lục.
- Chú thích đánh số liên tục. Phụ lục đánh số A, B, C.

Mẫu không tự kiểm tra số trang tối thiểu và tối đa.

## Lỗi thường gặp

| Hiện tượng | Cách xử lý |
|---|---|
| PDF **trang trắng** trong Preview (macOS 26 trở lên) | pdfLaTeX dùng font Type 1 mà macOS mới không hỗ trợ. Chuyển sang LuaLaTeX hoặc XeLaTeX. |
| Trích dẫn hiện `[?]` | BibTeX chưa chạy. Dùng `latexmk main.tex`. |
| Mục lục hoặc số trang chưa cập nhật | Biên dịch lại, hoặc `latexmk -g main.tex`. |
| Chữ tiếng Việt lỗi trong khối mã nguồn | Gói `listings` hỗ trợ Unicode kém. Viết chú thích mã không dấu. |
| `File ... .sty not found` | Cài gói còn thiếu (`tlmgr install <tên-gói>`) hoặc dùng TeX Live đầy đủ. |

## Đóng góp

Phát hiện chỗ chưa đúng quy định hoặc lỗi biên dịch, mời bạn mở Issue hoặc Pull Request.

## Giấy phép

Mã nguồn mẫu phát hành theo [giấy phép MIT](LICENSE). **Logo UTH** (`picture/uth.png`) và tên trường thuộc quyền của Trường Đại học Giao thông Vận tải Thành phố Hồ Chí Minh, **không** thuộc phạm vi giấy phép MIT.

Nội dung bài làm bạn viết bằng mẫu này là của bạn.

Người biên soạn: Trịnh Văn Chung ([@chungtv](https://github.com/chungtv))
