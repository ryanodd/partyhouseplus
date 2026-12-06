if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

var aimDirection = dir * 90;

if (instance_place(x + (dcos(aimDirection) * 16), y - (dsin(aimDirection) * 16), oJPlat___Wall))
{
    timer = 0;
    exit;
}

timer++;

if (timer >= TIME_TO_FIRE)
{
    timer = 0;
    TIME_TO_FIRE = 150;
    var fireball = instance_create(x + 8, y + 8, o29_Fireball);
    
    if (instance_exists(fireball))
    {
        fireball.direction = aimDirection;
        fireball.speed = 3;
        fireball.origin = id;
        fireball.killCredit = killCredit;
    }
}
