function scr07_CheckDrawOkay()
{
    return (verify(o07_Player) && (o07_Player.sprite_index == s07_pRespawn || o07_Player.sprite_index == s07_pTeleEnter || o07_Player.sprite_index == s07_pTeleExit || o07_Player.sprite_index == s07_pWalkIn)) || ((verify(o07__Game) && (o07__Game.introPlaying != 0 || o07__Game.state == UnknownEnum.Value_1)) || verify(oDCut));
}

enum UnknownEnum
{
    Value_1 = 1
}
