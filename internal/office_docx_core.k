namespace office_docx_core;

inline fn has_tag_at(s: const u8[:], pos: i64, tag: const u8[:]) -> bool {
    let tlen = tag.len;
    if pos < 0 || pos + tlen > s.len { return false; }
    let sub = s[pos..pos + tlen];
    for i in tlen { if sub[i] != tag[i] { return false; } }
    return true;
}
