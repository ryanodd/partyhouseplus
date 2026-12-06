if (!verify(p1))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
muteBGM();
scrSfx(soundSoulSpawn, 80);
timerActive = false;
state = 1;

with (o24_Dimmer)
    visible = true;

with (oEnemy)
{
    if (activeState == STATE_ACTIVE)
    {
        if (soulDestroy)
        {
            var puffx = sprite_get_width(sprite_index);
            var puffy = sprite_get_height(sprite_index);
            var puffnum = floor((puffx + puffy) * 0.1);
            
            repeat (puffnum)
            {
                var puffcx = (x - sprite_get_xoffset(sprite_index)) + scrIRandomRange(0, puffx);
                var puffcy = (y - sprite_get_yoffset(sprite_index)) + scrIRandomRange(0, puffy);
                scrFX(s24_FxSmoke, 1/3, puffcx, puffcy);
            }
            
            instance_destroy();
        }
        else
        {
            activeState = STATE_FROZEN;
            activeDepth = depth;
            depth = inactiveDepth;
        }
    }
}

with (o24_RockDropper)
{
    if (state != 0)
    {
        t = 0;
        state = 10;
    }
}

with (o24__eBulletPar)
{
    if (deletable)
        instance_destroy();
}

with (o24_Torch)
{
    mode = 1;
    sprite_index = s24_TorchSpirit;
    image_index = floor(image_index);
    image_speed = 0.1;
}

with (o24_bgGhosts)
{
    if (scrIRandomRange(0, 2) != 0)
        visible = true;
}

with (o24_bgMoon)
    image_index = 1;

with (o24_bgWaterfall)
{
    image_index = floor(image_index);
    image_speed = 0.02;
}

with (o24_bgWaterSplash)
{
    image_index = floor(image_index);
    image_speed = 0.02;
}

with (o24_bgStarsBig)
{
    image_index = floor(image_index);
    image_speed = 0.02;
}

with (o24_Item)
    instance_destroy();

with (o24_ItemWeaponHub)
    instance_destroy();

with (o24__Spawner)
    active = false;

with (o24_mplat)
    active = false;

with (p1)
{
    var soul = instance_create(x, y + 16, o24_PlayerSoul);
    soul.face = face;
    soulFragmentCount = (global.g24_deaths - 1) * 3;
    soulFragmentCount = clamp(soulFragmentCount, 1, 12);
    
    for (var i = 0; i < soulFragmentCount; i++)
    {
        var _fragment = instance_create(x, y + 24, o24_SoulFragment);
        
        with (_fragment)
        {
            if (scrIRandomRange(0, 2) == 0)
                enemy = scrChoose(0, 1, 2);
            else
                enemy = i % 3;
            
            xdest = x;
            ydest = y;
            var _safety = 0;
            
            while (point_distance(xdest, ydest, other.x, other.y + 24) < 64 || collision_rectangle(x - 16, y - 16, x + 16, y + 16, o24_SoulFragment, 0, 1))
            {
                xdest = scrIRandomRange(_xview + 24, (_xview + 384) - 24);
                xdest = (round(xdest / 16) * 16) + 8;
                ydest = scrIRandomRange(_yview + 24, (_yview + 216) - 24);
                ydest = (round(ydest / 16) * 16) + 8;
                x = xdest;
                y = ydest;
                
                if (_safety++ >= 100)
                    break;
            }
        }
    }
}

with (o24_SoulFragment)
{
    x = xstart;
    y = ystart;
}
