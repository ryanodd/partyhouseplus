function scr14_RandomName()
{
    var r = scrIRandomRange(0, 9);
    var prefix = scrString("name_prefix_" + string(r));
    r = scrIRandomRange(0, 9);
    var suffix = scrString("name_suffix_" + string(r));
    return prefix + suffix;
}
