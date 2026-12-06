if (!doExplosionEffect)
{
    tile_layer_delete_at(100000, x + 8, y + 8);
    tile_layer_delete_at(100000, x + 24, y + 8);
    tile_layer_delete_at(100000, x + 8, y + 24);
    tile_layer_delete_at(100000, x + 24, y + 24);
    exit;
}

if (scrOnScreenEx(32))
{
    with (o07__Game)
        scrSfx(soundWallExplode, 60);
}

with (o07_WallExplode)
{
    if (distance_to_object(other.id) < 16 && exploding == -1)
        exploding = 60;
}

instance_create(x + 16, y + 16, oFX_ExplosionBig);
instance_create(x + 16, y + 16, o07_ExplosionGen);
scrCreateBullet(oFX_ExplosionSmall, x + 16, y + 16, rand(1, 360), -1, -1, 3);
var _blastdir = rand(1, 360);
var _t = 10;

repeat (5)
{
    with (scrCreateBullet(oFX_Delay, x + 16, y + 16, _blastdir, -1, -1, 1))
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

with (o07_WallExplode)
{
    if (id != other.id && exploding == -1 && abs(x - other.x) <= 32 && abs(y - other.y) <= 32)
        exploding = max(5, explodingMax - 20);
}

with (o07__Enemy)
{
    if (abs(x - (other.x + 16)) <= 32 && abs(y - (other.y + 16)) <= 32)
    {
        hp = max(hp - 100, 0);
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
    }
}

with (instance_place(x, y, o07__Item))
    visible = true;

tile_layer_delete_at(100000, x + 8, y + 8);
tile_layer_delete_at(100000, x + 24, y + 8);
tile_layer_delete_at(100000, x + 8, y + 24);
tile_layer_delete_at(100000, x + 24, y + 24);
