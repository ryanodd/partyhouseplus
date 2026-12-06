if (invincible)
    exit;

if (teleporterInvincibilityCount > 0)
    exit;

if (chargeCount == chargeCountMax && type == TYPE_KAMIKAZE)
{
    scr01_Sacrifice();
}
else
{
    scrSfx(sfx_bonk00, 80);
    var obj = instance_create(x, y, o01_PlayerDead);
    
    if (other.x < x)
    {
        obj.hspd = 2;
        obj.face = -1;
    }
    else
    {
        obj.hspd = -2;
    }
    
    if (type == 1)
        obj.sprite_index = s01_ArcherHurt;
    else if (type == 2)
        obj.sprite_index = s01_ScoutHurt;
    else if (type == 3)
        obj.sprite_index = s01_EngineerHurt;
    else if (type == 4)
        obj.sprite_index = s01_KamikazeHurt;
}

muteBGM();
o01_Game.state = 2;
o01_Game.alarm[0] = 120;
instance_destroy();
