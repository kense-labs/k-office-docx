namespace office_docx;

import std;
import .internal.office_docx_core;

struct DocxSummary {
    ok:         bool = false,
    rc:         i64  = 0,
    paragraphs: i64  = 0,
    tables:     i64  = 0,
}

inline fn docx_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_docx_xml"; }
    if rc == 2 { return "unsupported_ooxml_node"; }
    return "unknown_error";
}

inline fn read_document(xml: const u8[:]) -> DocxSummary {
    if xml.len == 0 {
        return DocxSummary { ok: false, rc: 1, .. };
    }
    var paras:       i64 = 0;
    var tbls:        i64 = 0;
    var unsupported: i64 = 0;
    let n = xml.len;
    for i in n {
        if xml[i] == 60 {
            if office_docx_core::has_tag_at(xml, i, "<w:p>") { paras += 1; }
            else if office_docx_core::has_tag_at(xml, i, "<w:tbl") { tbls += 1; }
            else if office_docx_core::has_tag_at(xml, i, "<w:ole") { unsupported += 1; }
        }
    }
    if unsupported > 0 {
        return DocxSummary { ok: false, rc: 2, paragraphs: paras, tables: tbls };
    }
    return DocxSummary { ok: true, rc: 0, paragraphs: paras, tables: tbls };
}
