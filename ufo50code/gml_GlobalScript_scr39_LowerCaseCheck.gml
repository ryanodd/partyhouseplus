function scr39_LowerCaseCheck(arg0)
{
    if (global.profileLanguage != global.LANG_GERMAN)
        return string_lower(arg0);
    
    return arg0;
}
