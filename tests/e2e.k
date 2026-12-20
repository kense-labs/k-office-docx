import std;
import office_docx from "..";

fn main() {
    let r = office_docx::read_document("<w:p>Hello</w:p><w:tbl></w:tbl><w:p>End</w:p>");
    assert(r.ok && r.paragraphs == 2 && r.tables == 1);

    let bad = office_docx::read_document("<w:p>Hi</w:p><w:ole/>");
    assert(!bad.ok && bad.rc == 2);
    assert(office_docx::docx_diagnostic(bad.rc) == "unsupported_ooxml_node");

    let e = office_docx::read_document("");
    assert(!e.ok && e.rc == 1);
    assert(office_docx::docx_diagnostic(0) == "ok");
    assert(office_docx::docx_diagnostic(1) == "empty_docx_xml");
    assert(office_docx::docx_diagnostic(2) == "unsupported_ooxml_node");
    assert(office_docx::docx_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
