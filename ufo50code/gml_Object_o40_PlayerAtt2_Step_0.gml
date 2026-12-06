x += (2 * face);

if (t++ >= 15)
{
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oBlockPar) || !scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}

var knight = instance_place(x, y, o40_eKnight);

if (knight)
{
    if (face != knight.face)
    {
        instance_destroy();
        exit;
    }
}

var enemy = instance_place(x, y, oEnemy);

if (enemy)
{
    if (enemy.hitId != id)
    {
        if (enemy.life > 1)
        {
            enemy.life -= 1;
            enemy.hitId = id;
        }
        else
        {
            scrSfx(sfx_burn00, 65);
            instance_create(enemy.x, enemy.y, o40_FxFire);
            
            with (enemy)
                instance_destroy();
        }
    }
    
    instance_destroy();
}
