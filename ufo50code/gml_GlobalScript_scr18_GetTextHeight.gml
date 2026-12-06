function scr18_GetTextHeight()
{
    if (global.language == global.LANG_FRENCH || global.language == global.LANG_ITALIAN || global.language == global.LANG_GERMAN || global.language == global.LANG_SPANISH || global.language == global.LANG_BRAZILIAN)
        return 64;
    else
        return 48;
}
