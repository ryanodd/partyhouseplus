function scrUpdateLanguage(arg0)
{
    var _returnValue = true;
    
    if (arg0 != global.language)
    {
        global.language = arg0;
        global.jpvoff = 0;
        
        if (global.language == global.LANG_JAPANESE)
            global.jpvoff = -1;
        
        if (!scrLoadLibraryText())
            _returnValue = false;
        
        if (!scrLoadGameText())
            _returnValue = false;
        
        scrDefinePillars();
        scrDefineMeta();
        scrDefineLang();
        scrDefineLibraryBG();
        scrDefineFilter();
        scrDefineAch();
        scrDefineGenres();
        scrDefineIconStyles();
        
        if (global.currFile >= 1 && global.currFile <= global.NUM_PROFILES)
        {
            if (global.paused)
            {
                instance_activate_object(oPet_Buddy);
                instance_activate_object(oPet_Item);
            }
            
            with (oPet_Buddy)
            {
                with (oPet_Item)
                    instance_destroy();
                
                scrPetCreateItems();
            }
            
            if (global.paused)
            {
                instance_deactivate_object(oPet_Buddy);
                instance_deactivate_object(oPet_Item);
            }
            
            if (global.paused)
                instance_activate_object(oLibrary);
            
            with (oLibrary)
            {
                scrOpenCurrFile();
                strProgress = scrGetRecords();
                scrCloseCurrFile();
                
                if (state == STATE_GAMES && substate == SUB_GAME_INSPECT && global.selGame >= 1 && global.selGame <= global.NUM_LIBRARY_GAMES)
                    event_user(14);
            }
            
            if (global.paused)
                instance_deactivate_object(oLibrary);
        }
    }
    
    return _returnValue;
}
