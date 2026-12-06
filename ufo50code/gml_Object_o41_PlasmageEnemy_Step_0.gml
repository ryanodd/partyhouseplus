var onScreen = scrOnScreenMargin(384, 192);

if (!onScreen)
    exit;

if (disableMovement)
    exit;

event_inherited();
var target = instance_nearest(x, y, o41_ArmyAnt);

if (!verify(target))
    target = o41_Mini;

fireAngle += 4;

if (verify(fire))
{
    fire.x = x + (fireRad * dcos(fireAngle));
    fire.y = (y + 4) - (fireRad * dsin(fireAngle));
    fire.aX = fire.x;
    fire.aY = fire.y;
}

if (collision_rectangle(bbox_left, y, bbox_right, y + 80, oJPlat___Wall, 0, 1))
    deltaY = -1;
else
    deltaY = 0;

moveTimer++;

if (moveTimer == 80 || (moveTimer == 160 && verify(target)))
{
    if (!verify(fire))
    {
        fire = instance_create(x + (fireRad * dcos(fireAngle)), (y + 4) - (fireRad * dsin(fireAngle)), o41_PlasmageFire);
        
        with (fire)
            owner = other.id;
    }
    
    if (target.x <= x)
        faceDirection = LEFT;
    else
        faceDirection = RIGHT;
}

if (moveTimer == 200)
{
    with (o41_Game)
        scrSfx(soundPlasmageCharge, 30, false, false);
}

if (moveTimer >= 200)
{
    fireAngle += 20;
    mode = STOP;
}

if (moveTimer == 260)
{
    if (verify(target))
    {
        with (fire)
        {
            with (o41_Game)
                scrSfx(soundPlasmageShoot, 60);
            
            var dir = point_direction(x, y, target.x, target.y);
            var spd = 5;
            deltaX = spd * dcos(dir);
            deltaY = -spd * dsin(dir);
        }
        
        fire = -4;
    }
}

if (moveTimer == 292)
{
    mode = PATROL;
    moveTimer = scrIRandomRange(-64, 32);
}
