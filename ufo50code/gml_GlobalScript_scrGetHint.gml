function scrGetHint()
{
    if (global.currGameID == 41)
        return scrString("hint_camouflage");
    
    if (global.currGameID == 4)
        return scrString("hint_party_house");
    
    if (global.currGameID == 36)
        return scrString("hint_ninpek");
    
    if (global.currGameID == 34)
        return scrString("hint_star_waspir");
    
    if (global.currGameID == 17)
        return scrString("hint_attactics");
    
    if (global.currGameID == 2)
        return scrString("hint_barbuta");
    
    if (global.currGameID == 40)
    {
        isTerminalCode = true;
        var _termCode = scrString("game_cheat_51_1");
        _termCode = "." + string_copy(_termCode, 1, 4) + "-" + string_copy(_termCode, 5, 8);
        return _termCode;
    }
    
    if (global.crashToTerminal == 1)
        return scrString("hint_waldorfs_journey");
    
    if (global.currGameID == 21)
        return scrString("hint_warptank");
    
    if (global.currGameID == 16)
        return scrString("hint_kick_club");
    
    if (global.currGameID == 26)
        return scrString("hint_rakshasa");
    
    if (global.currGameID == 24)
        return scrString("hint_mooncat");
    
    if (global.currGameID == 11)
        return scrString("hint_planet_zoldath");
    
    if (global.currGameID == 48)
    {
        isTerminalCode = true;
        var _termCode = scrString("game_cheat_51_2");
        _termCode = "." + string_copy(_termCode, 1, 4) + "-" + string_copy(_termCode, 5, 8);
        return _termCode;
    }
    
    if (global.crashToTerminal == 2)
        return scrString("hint_rock_on_island");
    
    if (global.currGameID == 44)
        return scrString("hint_hyper_contender");
    
    if (global.currGameID == 42)
        return scrString("hint_devilition");
    
    if (global.currGameID == 5)
        return scrString("hint_fist_hell");
    
    if (global.currGameID == 9)
        return scrString("hint_golfaria");
    
    if (global.currGameID == 6)
        return scrString("hint_campanella_2");
    
    if (global.currGameID == 38)
    {
        isTerminalCode = true;
        var _termCode = scrString("game_cheat_51_3");
        _termCode = "." + string_copy(_termCode, 1, 4) + "-" + string_copy(_termCode, 5, 8);
        return _termCode;
    }
    
    if (global.crashToTerminal == 3)
        return scrString("hint_mortol_2");
    
    if (global.currGameID == 1)
        return scrString("hint_pingolf");
    
    if (global.currGameID == 23)
        return scrString("hint_grimstone");
    
    if (global.currGameID == 12)
        return scrString("hint_block_koala");
    
    if (global.currGameID == 18)
        return scrString("hint_onion_delivery");
    
    if (global.currGameID == 32)
        return scrString("hint_rail_heist");
    
    if (global.currGameID == 13)
    {
        isTerminalCode = true;
        var _termCode = scrString("game_cheat_51_4");
        _termCode = "." + string_copy(_termCode, 1, 4) + "-" + string_copy(_termCode, 5, 8);
        return _termCode;
    }
    
    return "";
}
