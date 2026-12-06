event_inherited();

if (o35_Game.gameState != 1 || instance_exists(oTextBox))
{
    image_index -= image_speed;
    exit;
}

scr35_EnemyDecideAttack();
scr35_EnemyDecideJumpIn(2, 1, -1);
scr35_EnemyDecideJumpOut(2, hpMax * 0.25, false, false);
var _enemyCount = 0;

with (o35__Enemy)
{
    if (inForeground)
        _enemyCount++;
}

if (_enemyCount < 3 && inForeground)
{
    flyHeight = 72;
    
    if (instance_number(o35__Enemy) == 1)
        attackCurr = 1;
}
else
{
    flyHeight = 48;
}

if (hpPrev > hp)
{
    y -= 8;
    ySpeed = -2;
    z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;
    timeToReact = 0;
}

var _proj = scr35_EnemyStep(false, false, false, false, false, false, false, false);

if (_proj != -4)
{
    if (_proj.object_index == o35_eProjectile)
    {
        instance_destroy(_proj);
        
        for (var _i = 0; _i <= 180; _i += 45)
        {
            with (instance_create(x, y, o35_eProjectile))
            {
                attackPow = 5;
                attackStam = 4;
                depth = other.depth - 1;
                alarm[0] = 10;
                hspeed = lengthdir_x(5, _i);
                vspeed = lengthdir_y(3 + scrRandom(3), _i);
                sprite_index = s35_eShroomSpore;
                image_speed = 0;
                moveType = 0;
                xForce = scrRandomRange(-1, 1);
                xAcc = -xForce * 0.5;
                yForce = 0;
                yAcc = 0.5;
            }
        }
    }
    else
    {
        instance_destroy(_proj);
        
        for (var _i = 0; _i <= 360; _i += 45)
        {
            with (instance_create(x, y, o35_eHealCloud))
            {
                depth = other.depth - 1;
                alarm[0] = 60;
                hspeed = lengthdir_x(3, _i);
                vspeed = lengthdir_y(3, _i) + 1;
                friction = 0.1;
                owner = other.id;
            }
        }
    }
}

hpPrev = hp;
