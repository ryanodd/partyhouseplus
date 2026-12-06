function scrInitText()
{
    global.encoding[0] = 1;
    global.decoding[0] = 1;
    global.encoding[1] = 1;
    global.decoding[1] = 1;
    global.encoding[2] = 1;
    global.decoding[2] = 1;
    global.encoding[3] = 1;
    global.decoding[3] = 1;
    global.encoding[4] = 1;
    global.decoding[4] = 1;
    global.encoding[5] = 1;
    global.decoding[5] = 1;
    global.encoding[6] = 1;
    global.decoding[6] = 1;
    global.encoding[7] = 1;
    global.decoding[7] = 1;
    global.encoding[8] = 1;
    global.decoding[8] = 1;
    global.encoding[9] = 1;
    global.decoding[9] = 1;
    global.encoding[10] = 1;
    global.decoding[10] = 1;
    global.encoding[11] = 1;
    global.decoding[11] = 1;
    global.encoding[12] = 1;
    global.decoding[12] = 1;
    global.encoding[13] = 1;
    global.decoding[13] = 1;
    global.encoding[14] = 1;
    global.decoding[14] = 1;
    global.encoding[15] = 1;
    global.decoding[15] = 1;
    global.encoding[16] = 1;
    global.decoding[16] = 1;
    global.encoding[17] = 1;
    global.decoding[17] = 1;
    global.encoding[18] = 1;
    global.decoding[18] = 1;
    global.encoding[19] = 1;
    global.decoding[19] = 1;
    global.encoding[20] = 1;
    global.decoding[20] = 1;
    global.encoding[21] = 1;
    global.decoding[21] = 1;
    global.encoding[22] = 1;
    global.decoding[22] = 1;
    global.encoding[23] = 1;
    global.decoding[23] = 1;
    global.encoding[24] = 1;
    global.decoding[24] = 1;
    global.encoding[25] = 1;
    global.decoding[25] = 1;
    global.encoding[26] = 1;
    global.decoding[26] = 1;
    global.encoding[27] = 1;
    global.decoding[27] = 1;
    global.encoding[28] = 1;
    global.decoding[28] = 1;
    global.encoding[29] = 1;
    global.decoding[29] = 1;
    global.encoding[30] = 1;
    global.decoding[30] = 1;
    global.encoding[31] = 1;
    global.decoding[31] = 1;
    global.encoding[32] = 1;
    global.decoding[32] = 1;
    global.encoding[33] = 1;
    global.decoding[33] = 1;
    global.encoding[34] = 1;
    global.decoding[34] = 1;
    global.encoding[35] = 1;
    global.decoding[35] = 1;
    global.encoding[36] = 1;
    global.decoding[36] = 1;
    global.encoding[37] = 1;
    global.decoding[37] = 1;
    global.encoding[38] = 1;
    global.decoding[38] = 1;
    global.encoding[39] = 1;
    global.decoding[39] = 1;
    global.encoding[40] = 1;
    global.decoding[40] = 1;
    global.encoding[41] = 1;
    global.decoding[41] = 1;
    global.encoding[42] = 1;
    global.decoding[42] = 1;
    global.encoding[43] = 1;
    global.decoding[43] = 1;
    global.encoding[44] = 1;
    global.decoding[44] = 1;
    global.encoding[45] = 1;
    global.decoding[45] = 1;
    global.encoding[46] = 1;
    global.decoding[46] = 1;
    global.encoding[47] = 1;
    global.decoding[47] = 1;
    global.encoding[48] = 1;
    global.decoding[48] = 1;
    global.encoding[49] = 1;
    global.decoding[49] = 1;
    global.encoding[50] = 1;
    global.decoding[50] = 1;
    global.encoding[51] = 2;
    global.decoding[51] = 2;
    scrDefineLang();
    global.LANG_BUILD = global.LANG_ENGLISH;
    scrOpenConfig();
    var _saveID = scrReadConfig("defaultLanguage", global.LANG_SAVE_ID[global.LANG_BUILD]);
    
    for (var i = 0; i < global.NUM_LANG; i++)
    {
        if (global.LANG_SAVE_ID[i] == _saveID)
            global.defaultLanguage = i;
    }
    
    scrCloseConfig();
    global.language = global.defaultLanguage;
    global.jpvoff = 0;
    
    if (global.language == global.LANG_JAPANESE)
        global.jpvoff = -1;
    
    global.TEXT_LIBRARY = {};
    global.TEXT_META = {};
    
    for (var i = 1; i <= global.NUM_GAMES; i++)
        global.TEXT_GAME[i] = {};
    
    if (!scrLoadLibraryText())
    {
    }
    
    global.EXTERNAL_TEXT_ERROR = "NOSTRING";
}
