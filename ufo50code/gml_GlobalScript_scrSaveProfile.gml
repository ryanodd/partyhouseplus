function scrSaveProfile()
{
    if (global.currFile < 1 || global.currFile > global.NUM_PROFILES)
        return false;
    
    scrOpenCurrFile();
    scrWriteString("profileName", global.currFileName);
    scrWriteReal("sortDefault", global.sortDefault);
    scrWriteReal("libraryBG", global.libraryBG);
    scrWriteReal("profileLanguage", global.LANG_SAVE_ID[global.profileLanguage]);
    scrCloseCurrFile();
    return true;
}
