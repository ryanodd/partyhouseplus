function scr51_PlayBGM(arg0)
{
    muteBGM();
    var _bgm = -1;
    
    switch (arg0)
    {
        case AREA_BASEMENT:
            _bgm = bgm51_gameplay02;
            break;
        
        case AREA_HALLWAY_1:
            _bgm = bgm51_gameplay03;
            break;
        
        case AREA_HUMAN_RESOURCES:
            _bgm = bgm51_gameplay04;
            break;
        
        case AREA_KITCHEN:
            _bgm = bgm51_gameplay25;
            break;
        
        case AREA_VESTIBULE:
            _bgm = bgm51_gameplay24;
            break;
        
        case AREA_PARKING_GARAGE:
            _bgm = bgm51_gameplay23;
            break;
        
        case AREA_UPPER_STAIRWELL:
            _bgm = bgm51_gameplay07;
            break;
        
        case AREA_LOWER_STAIRWELL:
            _bgm = bgm51_gameplay28;
            break;
        
        case AREA_SOUND_ROOM:
            _bgm = bgm51_gameplay05;
            break;
        
        case AREA_MANUFACTURING:
            _bgm = bgm51_gameplay11;
            break;
        
        case AREA_CLOSET:
            _bgm = bgm51_gameplay18;
            break;
        
        case AREA_HALLWAY_2:
            _bgm = bgm51_gameplay10;
            break;
        
        case AREA_RECEPTION:
            _bgm = bgm51_gameplay14;
            break;
        
        case AREA_MAIN_OFFICES:
            _bgm = bgm51_gameplay13;
            break;
        
        case AREA_SHOWER:
            _bgm = bgm51_gameplay12;
            break;
        
        case AREA_GYM:
            _bgm = bgm51_gameplay15;
            break;
        
        case AREA_DORMITORY:
            _bgm = bgm51_gameplay08;
            break;
        
        case AREA_BATHROOM:
            _bgm = bgm51_gameplay19;
            break;
        
        case AREA_MEETING_ROOM:
            _bgm = bgm51_gameplay06;
            break;
        
        case AREA_EXECUTIVE_LOUNGE:
            _bgm = bgm51_gameplay20;
            break;
        
        case AREA_HALLWAY_3:
            _bgm = bgm51_gameplay21;
            break;
        
        case AREA_STAIRS_TO_ROOF:
            _bgm = bgm51_gameplay22;
            break;
        
        case AREA_ROOFTOP:
            _bgm = bgm51_gameplay16;
            break;
        
        case AREA_CRAWL_SPACE:
            _bgm = bgm51_gameplay09;
            break;
        
        case AREA_CHUN_OFFICE:
            _bgm = bgm51_gameplay01;
            break;
        
        case AREA_PETTER_OFFICE:
            _bgm = bgm51_gameplay26;
            break;
        
        case AREA_MANAGER_OFFICE:
            _bgm = bgm51_gameplay27;
            break;
        
        case AREA_GAMES_ROOM:
            _bgm = bgm51_gameplay17;
            break;
        
        case AREA_WINSTON_OFFICE:
            _bgm = bgm51_gameplay29;
            break;
        
        case AREA_TAO_OFFICE:
            _bgm = bgm51_gameplay30;
            break;
        
        case AREA_CAPSULE_ROOM:
            _bgm = bgm51_gameplay02;
            break;
    }
    
    return scrBGM(_bgm, true);
}
