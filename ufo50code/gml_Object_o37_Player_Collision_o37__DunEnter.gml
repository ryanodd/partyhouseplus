if (!verify(oGame))
    exit;

if (sprite_index != s37_PlayerDis && state != 101 && !oGame.sprite_index != sFadeBlack && !oGame.sprite_index != sFadeOutDiamond && !oGame.sprite_index != sFadeInDiamond)
{
    muteBGM();
    
    if (verify(o37_Game))
    {
        o37_Game.stateBGM = 0;
        o37_Game.tBGM = 0;
        scrSfx(o37_Game.soundTransition, 85);
    }
    
    with (o37__Enemy)
        event_user(9);
    
    with (o37_Game)
        event_user(9);
    
    sprite_index = s37_PlayerDis;
    oGame.fadeOut = true;
    oGame.image_index = 0;
    state = 101;
    speed = 0;
}
