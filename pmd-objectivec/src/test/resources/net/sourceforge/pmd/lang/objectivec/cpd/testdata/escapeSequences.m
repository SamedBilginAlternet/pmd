void strings(void) {
    // unknown escape sequences, see #4394
    NSString *regex = @"^([\\[\\]\{\\}\\*\\'#%+=_|~<>.,?!-/:;()$&@\\s]|\\w){4,15}$";
    const char *path = "\d+\/\w\ \.";

    // known escape sequences
    const char *simple = "\a\b\e\f\n\r\t\v\\\'\"\?";
    const char *numeric = "\0\7\33\101\x1b\x1B\u00a9\U0001F600";

    NSString *continued = @"first line \
second line \{ \"quoted\"";
    NSString *ends = @"\\", *empty = @"";
}

void chars(void) {
    char unknown[] = { '\{', '\d', '\/' };
    char simple[] = { 'a', '"', '\n', '\e', '\'', '\"', '\\', '\?' };
    char numeric[] = { '\0', '\33', '\101', '\377', '\x1b' };
    wchar_t wide = L'\u00a9';
    FourCharCode code = 'abc\?';
}
