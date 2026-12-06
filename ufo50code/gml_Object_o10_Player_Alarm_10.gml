with (o10_Game)
{
    muteBGM();
    scrSfx(sfx_explosion01, 80);
    bgmState = BGM_STATE_OFF;
}

state = -99;
instance_create(x, y, o10_pExplosion);
o10_Game.state = -1;
var _itemCount = 0;
var _itemCurr = 0;

with (o10__Item)
{
    if (collected == 1)
        _itemCount++;
}
