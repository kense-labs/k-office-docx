namespace office_docx_core;

fn has_tag_at(s: const u8[:], pos: i64, tag: const u8[:]) -> bool {
    if pos + tag.len > s.len { return false; }
    for i in 0..tag.len {
        if s[pos + i] != tag[i] { return false; }
    }
    return true;
}
