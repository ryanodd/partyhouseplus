if (alreadyBeaten)
    exit;

event_inherited();

for (var _i = 0; _i < 20; _i++)
{
    var _pos = o07__Game.miniBossDefeated[_i];
    
    if (_pos[0] == 0 && _pos[1] == 0)
    {
        o07__Game.miniBossDefeated[_i] = [xstart, ystart];
        break;
    }
}

var _fightOver = true;

with (o07_eWallCrawlBig)
{
    if (id != other.id)
        _fightOver = false;
}

if (_fightOver)
{
    muteBGM();
    
    with (o07__Game)
    {
        tBgm = 60;
        bossActive = false;
    }
}

with (instance_create(x, y, oFX_TimedSprite))
{
    sprite_index = other.sprite_index;
    image_index = other.image_index;
    image_xscale = other.image_xscale;
    flicker = false;
    alarm[0] = 30;
}

with (instance_create(x, y, oFX_TimedSprite))
{
    sprite_index = other.sprite_index;
    image_index = other.image_index;
    image_xscale = other.image_xscale;
    flicker = true;
    alarm[0] = 60;
}

instance_create(x, y, oFX_ExplosionBig);
instance_create(x, y, o07_ExplosionGen);

repeat (4)
    scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);

var _blastdir = rand(1, 360);
var _t = 10;

repeat (5)
{
    with (scrCreateBullet(oFX_Delay, x, y, _blastdir, -1, -1, 1))
    {
        sprite_index = sFX_ExplosionBig;
        image_speed = 0.2;
        direction = _blastdir;
        speed = 2;
        alarm[0] = _t;
    }
    
    _t += 5;
    _blastdir += 72;
}
