if (disableMovement)
    exit;

if (command && shootTimer < 199)
{
    underControl = !underControl;
    
    if (underControl)
        shootTimer = 199;
    
    command = false;
}

event_inherited();

if (gripWall && !scr41_OnScreen(id))
    ignoreFloor = true;
else
    ignoreFloor = false;

if (!gripWall)
{
    if (collision_rectangle(bbox_left - 1, bbox_top + 4, bbox_left, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        gripWall = true;
        faceDirection = RIGHT;
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
    }
    
    if (collision_rectangle(bbox_right, bbox_top + 4, bbox_right + 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        gripWall = true;
        faceDirection = LEFT;
        deltaX = 0;
        deltaY = 0;
        gravityOn = false;
    }
}
else
{
    if (faceDirection == RIGHT && !collision_rectangle(bbox_left - 1, bbox_top + 4, bbox_left, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        gripWall = false;
        gravityOn = true;
    }
    
    if (faceDirection == LEFT && !collision_rectangle(bbox_right, bbox_top + 4, bbox_right + 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 4, oJPlat___Wall, false, true))
    {
        gripWall = false;
        gravityOn = true;
    }
}

if (scr41_OnScreen(id))
{
    shootTimer++;
    
    if (underControl)
        shootTimer += 4;
    
    if (shootTimer >= 200)
    {
        with (o41_Game)
            scrSfx(soundEnemy5Shoot, 32, false, false);
        
        var shot;
        
        if (gripWall)
            shot = scr41_FireProjectile(o41_EnemyProjectile, x + (6 * faceDirection), y + 3, 3 * faceDirection, 0);
        else
            shot = scr41_FireProjectile(o41_EnemyProjectile, x + (3 * faceDirection), y - 6, 0, -3);
        
        shootTimer = -50;
        
        with (shot)
            damage *= 2;
    }
}

if (gripWall)
    deltaY = 0;

if (scr41_OnScreen(id) && gripWall && shootTimer >= 60 && shootTimer <= 160 && verify(o41_Mini))
{
    if (o41_Mini.y < y && faceDirection == RIGHT && collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_left, bbox_top - 1, oJPlat___Wall, 0, 1))
        deltaY = -0.15;
    
    if (o41_Mini.y < y && faceDirection == LEFT && collision_rectangle(bbox_right, bbox_top - 1, bbox_right + 1, bbox_top - 1, oJPlat___Wall, 0, 1))
        deltaY = -0.15;
    
    if (o41_Mini.y > y && faceDirection == RIGHT && collision_rectangle(bbox_left - 1, bbox_bottom + ADDITIONAL_HEIGHT + 1, bbox_left, bbox_bottom + ADDITIONAL_HEIGHT + 1, oJPlat___Wall, 0, 1))
        deltaY = 0.15;
    
    if (o41_Mini.y > y && faceDirection == LEFT && collision_rectangle(bbox_right, bbox_bottom + ADDITIONAL_HEIGHT + 1, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT + 1, oJPlat___Wall, 0, 1))
        deltaY = 0.15;
}
