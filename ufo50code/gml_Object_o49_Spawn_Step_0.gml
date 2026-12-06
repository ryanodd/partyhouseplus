if (!verify(o49_Game))
    exit;

if (counter > 0)
    counter--;

if (global.cheatID == 2)
    counter = -1;

if (counter == 0)
{
    var obj = -4;
    
    if (spawnType > 0)
    {
        if (spawnType == TRUCK)
            obj = instance_create(x, y, o49_EnemyTruck);
        
        if (spawnType == BRUSH)
            obj = instance_create(x, y, o49_EnemyBrush);
        
        if (spawnType == SLUG)
            obj = instance_create(x, y, o49_EnemySlug);
        
        if (spawnType == PLANE)
            obj = instance_create(x, y, o49_EnemyPlane);
        
        if (spawnType == SPIKE)
            obj = instance_create(x, y, o49_EnemySpikeTruck);
        
        if (spawnType == FOURSPIKE)
            obj = instance_create(x, y, o49_Enemy4Spike);
        
        if (spawnType == GRENADE)
            obj = instance_create(x, y, o49_EnemyGrenade);
        
        if (spawnType == BLOB)
            obj = instance_create(x, y, o49_EnemyBlob);
        
        if (verify(obj))
        {
            if (image_angle == 0)
            {
                obj.y -= TILE_DIM;
                obj.faceDirection = UP;
            }
            
            if (image_angle == 180)
            {
                obj.y += TILE_DIM;
                obj.faceDirection = DOWN;
            }
            
            if (image_angle == 90)
            {
                obj.x -= TILE_DIM;
                obj.faceDirection = LEFT;
            }
            
            if (image_angle == 270)
            {
                obj.x += TILE_DIM;
                obj.faceDirection = RIGHT;
            }
            
            obj.actualX = obj.x;
            obj.actualY = obj.y;
            obj.defaultDirection = defaultDirection;
            obj.defaultRotation = defaultRotation;
            defaultDirection++;
            
            if (defaultDirection > 4)
            {
                defaultDirection = 1;
                defaultRotation *= -1;
            }
            
            obj.visible = false;
        }
    }
    else if (spawnType == -1 || spawnType == -2)
    {
        obj = instance_create(x, y, o49_Racer);
        
        if (verify(obj))
        {
            if (image_angle == 0)
            {
                obj.y -= TILE_DIM;
                obj.faceDirection = UP;
            }
            
            if (image_angle == 180)
            {
                obj.y += TILE_DIM;
                obj.faceDirection = DOWN;
            }
            
            if (image_angle == 90)
            {
                obj.x -= TILE_DIM;
                obj.faceDirection = LEFT;
            }
            
            if (image_angle == 270)
            {
                obj.x += TILE_DIM;
                obj.faceDirection = RIGHT;
            }
            
            obj.actualX = obj.x;
            obj.actualY = obj.y;
            obj.myColor = abs(spawnType);
            obj.invincibleTimer = obj.POST_SPAWN_SAFE_TIME;
            obj.stopMovement = false;
            obj.moveCurrent = obj.faceDirection;
            obj.movePrev = obj.faceDirection;
            obj.moveChoice = obj.faceDirection;
            obj.controller = abs(spawnType) - 1;
        }
    }
    
    counter = -1;
}

if (counter > 0)
{
    image_speed = 0.2;
}
else
{
    image_speed = 0;
    image_index = 0;
}
