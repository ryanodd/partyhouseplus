function scr22_CharacterTraits(arg0, arg1)
{
    with (arg1)
    {
        num = arg0;
        dodgeType = 0;
        name = "";
        statMoveSpeed = 2;
        statAtkSpeed = 2;
        statHitPower = 2;
        statControl = 2;
        var spacer = global.CARRIAGE_RETURN + global.CARRIAGE_RETURN;
        
        switch (num)
        {
            case 0:
                name = scrString("name_kotaro");
                sprStand = s22_KotaroStand;
                sprWalk = s22_KotaroWalk;
                sprSlash = s22_KotaroSlash;
                sprRoll = s22_KotaroRoll;
                sprHurt = s22_KotaroHurt;
                sprWin = s22_KotaroWin;
                sprLose = s22_KotaroLose;
                sprBlock = s22_KotaroBlock;
                statMoveSpeed = 2;
                statAtkSpeed = 2;
                statHitPower = 3;
                statControl = 2;
                winStory = scrString("kotaro_1") + spacer + scrString("kotaro_2") + spacer + scrString("kotaro_3") + spacer + scrString("kotaro_4") + spacer + scrString("kotaro_5") + spacer + scrString("kotaro_6");
                break;
            
            case 1:
                name = scrString("name_ayumi");
                sprStand = s22_NaokoStand;
                sprWalk = s22_NaokoWalk;
                sprSlash = s22_NaokoSlash;
                sprRoll = s22_NaokoRoll;
                sprHurt = s22_NaokoHurt;
                sprWin = s22_NaokoWin;
                sprLose = s22_NaokoLose;
                sprBlock = s22_NaokoBlock;
                statMoveSpeed = 3;
                statAtkSpeed = 3;
                statHitPower = 2;
                statControl = 2;
                winStory = scrString("ayumi_1") + spacer + scrString("ayumi_2") + spacer + scrString("ayumi_3");
                break;
            
            case 2:
                name = scrString("name_tomoe");
                sprStand = s22_AkechiStand;
                sprWalk = s22_AkechiWalk;
                sprSlash = s22_AkechiSlash;
                sprRoll = s22_AkechiRoll;
                sprHurt = s22_AkechiHurt;
                sprWin = s22_AkechiWin;
                sprLose = s22_AkechiLose;
                sprBlock = s22_AkechiBlock;
                statMoveSpeed = 2;
                statAtkSpeed = 2;
                statHitPower = 2;
                statControl = 3;
                dodgeType = 2;
                winStory = scrString("tomoe_1") + spacer + scrString("tomoe_2") + spacer + scrString("tomoe_3");
                break;
            
            case 3:
                name = scrString("name_raizo");
                sprStand = s22_RaizoStand;
                sprWalk = s22_RaizoWalk;
                sprSlash = s22_RaizoSlash;
                sprRoll = s22_RaizoRoll;
                sprHurt = s22_RaizoHurt;
                sprWin = s22_RaizoWin;
                sprLose = s22_RaizoLose;
                sprBlock = s22_RaizoBlock;
                statMoveSpeed = 2;
                statAtkSpeed = 2;
                statHitPower = 3;
                statControl = 1;
                winStory = scrString("raizo_1") + spacer + scrString("raizo_2") + spacer + scrString("raizo_3") + spacer + scrString("raizo_4");
                break;
            
            case 4:
                name = scrString("name_chiyome");
                sprStand = s22_NinjaStand;
                sprWalk = s22_NinjaWalk;
                sprSlash = s22_NinjaSlash;
                sprRoll = s22_NinjaRoll;
                sprHurt = s22_NinjaHurt;
                sprWin = s22_NinjaWin;
                sprLose = s22_NinjaLose;
                sprBlock = s22_NinjaBlock;
                statMoveSpeed = 2.5;
                statAtkSpeed = 3;
                statHitPower = 1;
                statControl = 2;
                dodgeType = 3;
                winStory = scrString("chiyome_1") + spacer + scrString("chiyome_2") + spacer + scrString("chiyome_3") + spacer + scrString("chiyome_4") + spacer + scrString("chiyome_5");
                break;
            
            case 5:
                name = scrString("name_yamada");
                sprStand = s22_YamadaStand;
                sprWalk = s22_YamadaWalk;
                sprSlash = s22_YamadaSlash;
                sprRoll = s22_YamadaRoll;
                sprHurt = s22_YamadaHurt;
                sprWin = s22_YamadaWin;
                sprLose = s22_YamadaLose;
                sprBlock = s22_YamadaBlock;
                statMoveSpeed = 1;
                statAtkSpeed = 1;
                statHitPower = 2;
                statControl = 2;
                dodgeType = 1;
                winStory = scrString("yamada_1") + spacer + scrString("yamada_2") + spacer + scrString("yamada_3");
                break;
        }
        
        return name;
    }
}
