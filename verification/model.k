import std;
import office_docx from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 6;
        let xml: const u8[:] = if m == 0 { "" }
            else if m == 1 { "<w:p>a</w:p>" }
            else if m == 2 { "<w:p>a</w:p><w:p>b</w:p>" }
            else if m == 3 { "<w:p>a</w:p><w:tbl/>" }
            else if m == 4 { "<w:ole>" }
            else { "<w:p>x</w:p><w:ole>" };
        let exp = m >= 1 && m <= 3;
        let ep = if m == 1 || m == 3 { 1 } else if m == 2 { 2 } else { 0 };
        let et = if m == 3 { 1 } else { 0 };
        let r = office_docx::read_document(xml);
        let post = if exp {
            r.rc == 0 && r.paragraphs == ep && r.tables == et
        } else {
            r.rc > 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
