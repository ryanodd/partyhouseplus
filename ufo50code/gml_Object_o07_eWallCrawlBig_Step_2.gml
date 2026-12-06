if (alreadyBeaten)
{
    visible = false;
    exit;
}

event_inherited();
var _hpSum = 0;

with (o07_eWallCrawlBig)
{
    if (active)
        _hpSum += hp;
}

if (active)
    o07__Game.bossHP = _hpSum;
