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
    gravityOn = true;
    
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
        
        image_index = 1;
        image_speed = 0;
        
        if (gripWall)
            scr41_FireProjectile(o41_EnemyProjectile, x + (6 * faceDirection), y + 3, 3 * faceDirection, 0);
        else
            scr41_FireProjectile(o41_EnemyProjectile, x + (3 * faceDirection), y - 6, 0, -3);
        
        shootTimer = -50;
    }
    else if (shootTimer >= 0)
    {
        image_index = 0;
        image_speed = 0;
    }
}
