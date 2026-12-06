function scr33_PredictShot(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var disk;
    
    if (instance_exists(arg0))
        disk = arg0;
    else
        return -4;
    
    if (arg3 == UnknownEnum.Value_2)
    {
        var xPos = disk.pX + (dcos(arg1) * disk.radius * 2);
        var yPos = disk.pY - (dsin(arg1) * disk.radius * 2);
        disk = scr33_CreateProjectile(arg0, arg0.projType, arg0.player, xPos, yPos);
    }
    
    var ray = instance_create_depth(arg0, arg1, 0, o33_Ray);
    
    with (ray)
    {
        radius = disk.radius;
        pX = disk.pX;
        pY = disk.pY;
        x = disk.x;
        y = disk.y;
        initialX = pX;
        initialY = pY;
        mass = disk.mass;
        fric = disk.fric;
        bounceFric = disk.bounceFric;
        pinballAccel = disk.pinballAccel;
        bounceAccel = disk.bounceAccel;
        sprite_index = disk.sprite_index;
        image_index = disk.image_index;
        image_speed = 0;
        waterSafe = disk.waterSafe;
        sandSafe = disk.sandSafe;
        damage = disk.damage;
        ignoreID = disk;
        ballInfo = o33_Game.ballInfo;
        ballInfoMax = o33_Game.ballInfoMax;
        bounceCount = 0;
        
        if (arg3 == UnknownEnum.Value_2)
        {
            with (disk)
                instance_destroy();
        }
        
        vX = dcos(arg1) * arg2;
        vY = -dsin(arg1) * arg2;
        
        while (vX != 0 || vY != 0)
        {
            var _bounceIndex = 0;
            vX = fric * vX;
            vY = fric * vY;
            
            if (vX > -minimumVelocity && vX < minimumVelocity)
                vX = 0;
            
            if (vY > -minimumVelocity && vY < minimumVelocity)
                vY = 0;
            
            mag = sqrt((vX * vX) + (vY * vY));
            
            if (mag > 0)
            {
                nX = vX / mag;
                nY = vY / mag;
            }
            else
            {
                nX = 0;
                nY = 0;
                mag = 0;
            }
            
            var bX = vX;
            var bY = vY;
            var bMag = mag;
            wall = -4;
            var lastWall = -4;
            var lastX = pX;
            var lastY = pY;
            
            if (mag > 0)
            {
                wall = -4;
                
                if (collision_circle(pX + vX, pY + vY, radius + 2, o33___Ball, false, true))
                {
                    for (var i = 0; i < ballInfoMax; i++)
                    {
                        if (ballInfo[i][0] == id)
                            continue;
                        
                        if (ballInfo[i][4])
                            continue;
                        
                        if (ballInfo[i][0] == ignoreID)
                            continue;
                        
                        var dist = point_distance(ballInfo[i][1], ballInfo[i][2], pX + vX, pY + vY);
                        var both_radii = ballInfo[i][3] + radius;
                        
                        if (dist < both_radii)
                        {
                            wall = ballInfo[i][0];
                            break;
                        }
                    }
                }
                
                if (wall == -4)
                    wall = instance_place((pX + vX) - radius, (pY + vY) - radius, o33___Wall);
                
                while (wall)
                {
                    lastX = pX + vX;
                    lastY = pY + vY;
                    lastWall = wall;
                    mag -= 0.4;
                    
                    if (mag < 0)
                        mag = 0;
                    
                    vX = mag * nX;
                    vY = mag * nY;
                    wall = -4;
                    
                    for (var i = 0; i < ballInfoMax; i++)
                    {
                        if (ballInfo[i][0] == id)
                            continue;
                        
                        if (ballInfo[i][4])
                            continue;
                        
                        if (ballInfo[i][0] == ignoreID)
                            continue;
                        
                        var dist = point_distance(ballInfo[i][1], ballInfo[i][2], pX + vX, pY + vY);
                        var both_radii = ballInfo[i][3] + radius;
                        
                        if (dist < both_radii)
                        {
                            wall = ballInfo[i][0];
                            break;
                        }
                    }
                    
                    if (wall == -4)
                        wall = instance_place((pX + vX) - radius, (pY + vY) - radius, o33___Wall);
                    
                    if (mag == 0)
                    {
                        stuckInWall = wall;
                        
                        if (stuckInWall)
                            exit;
                        else
                            break;
                    }
                }
                
                wall = lastWall;
            }
            
            pX += vX;
            pY += vY;
            var _flooredPX = floor(pX);
            var _flooredPY = floor(pY);
            var _roundedPX;
            
            if ((pX - _flooredPX) < 0.5)
                _roundedPX = _flooredPX;
            else
                _roundedPX = ceil(pX);
            
            var _roundedPY;
            
            if ((pY - _flooredPY) < 0.5)
                _roundedPY = _flooredPY;
            else
                _roundedPY = ceil(pY);
            
            x = _roundedPX - radius;
            y = _roundedPY - radius;
            
            if (wall != -4)
            {
                hasBounced = true;
                var surfaceX, surfaceY;
                
                if (wall.shape == 0)
                {
                    surfaceX = 0;
                    surfaceY = 0;
                    var num = 0;
                    ds_list_clear(arg6);
                    var wallNum = instance_place_list(lastX - radius, lastY - radius, o33___Wall, arg6, false);
                    
                    if (wallNum > 0)
                    {
                        for (var j = 0; j < wallNum; j++)
                        {
                            if (dot_product(bX, bY, ds_list_find_value(arg6, j).sX, ds_list_find_value(arg6, j).sY) < 0)
                            {
                                surfaceX += ds_list_find_value(arg6, j).sX;
                                surfaceY += ds_list_find_value(arg6, j).sY;
                                num++;
                            }
                        }
                    }
                    
                    if (num > 0)
                    {
                        surfaceX /= num;
                        surfaceY /= num;
                        var magTemp = sqrt((surfaceX * surfaceX) + (surfaceY * surfaceY));
                        surfaceX /= magTemp;
                        surfaceY /= magTemp;
                    }
                    
                    if (num == 0)
                        exit;
                }
                else if (wall.shape == 1)
                {
                    surfaceX = pX - wall.pX;
                    surfaceY = pY - wall.pY;
                    var magTemp = sqrt((surfaceX * surfaceX) + (surfaceY * surfaceY));
                    
                    if (magTemp > 0)
                    {
                        surfaceX = surfaceX / magTemp;
                        surfaceY = surfaceY / magTemp;
                    }
                    else
                    {
                        magTemp = 0;
                    }
                }
                
                var uX = dot_product(bX, bY, surfaceX, surfaceY) * surfaceX;
                var uY = dot_product(bX, bY, surfaceX, surfaceY) * surfaceY;
                var wX = bX - uX;
                var wY = bY - uY;
                vX = wX - uX;
                vY = wY - uY;
                vX *= bounceFric;
                vY *= bounceFric;
                
                if (wall.isMoveable)
                {
                    arg5[_bounceIndex] = wall.id;
                    _bounceIndex++;
                    surfaceX *= -1;
                    surfaceY *= -1;
                    mag = sqrt((vX * vX) + (vY * vY));
                    
                    if (mag > 0)
                    {
                        nX = vX / mag;
                        nY = vY / mag;
                    }
                    else
                    {
                        mag = 0;
                    }
                    
                    if (wall.vX != 0 || wall.vY != 0)
                    {
                        wall.mag = sqrt((wall.vX * wall.vX) + (wall.vY * wall.vY));
                        wall.nX = wall.vX / wall.mag;
                        wall.nY = wall.vY / wall.mag;
                    }
                    else
                    {
                        wall.mag = 0;
                        wall.nX = -surfaceX;
                        wall.nY = -surfaceY;
                    }
                    
                    var oldMag = mag;
                    var oldMagWall = wall.mag;
                    var totalMomentum = (mag * mass) + (wall.mag * wall.mass);
                    var halfMomentum = totalMomentum / 2;
                    mag = halfMomentum / mass;
                    
                    if (!ghost)
                        wall.mag = halfMomentum / wall.mass;
                    
                    if (immobile && oldMag == 0)
                        mag = 0;
                    
                    if (wall.immobile && oldMagWall == 0)
                        wall.mag = 0;
                    
                    vX = nX * mag;
                    vY = nY * mag;
                    vX *= bounceAccel;
                    vY *= bounceAccel;
                }
                else if (!wall.isMoveable)
                {
                    vX *= pinballAccel;
                    vY *= pinballAccel;
                    vX *= bounceAccel;
                    vY *= bounceAccel;
                }
            }
            
            if (!waterSafe && collision_circle(pX, pY, 64, o33_Water, false, false) != -4)
                nearWater = true;
            else
                nearWater = false;
            
            if (nearWater)
            {
                var waterHere = collision_circle(pX, pY, radius - 1, o33_Water, false, false);
                
                if (!onWater && waterHere != -4)
                    onWater = true;
                else if (onWater && waterHere == -4)
                    onWater = false;
                
                if (!drowned && !waterSafe && position_meeting(pX, pY, o33_Water))
                {
                    drowned = true;
                    vX = 0;
                    vY = 0;
                    mag = 0;
                }
            }
            
            if (!stopped && vX == 0 && vY == 0)
                stopped = true;
            else if (stopped && (vX != 0 || vY != 0))
                stopped = false;
            
            var sandHere = collision_circle(pX, pY, radius - 1, o33_Sand, false, true);
            
            if (!onSand && sandHere != -4)
            {
                onSand = true;
                
                if (!sandSafe)
                    fric = 0.8;
            }
            else if (onSand && sandHere == -4)
            {
                fric = 0.95;
                onSand = false;
            }
            
            var pickup = collision_circle(pX, pY, radius - 1, o33__EnvironmentPickup, false, true);
            var redundant = false;
            
            if (pickup != -4)
            {
                redundant = false;
                
                if (collectsIndex > 0)
                {
                    var i = collectsIndex - 1;
                    
                    while (i >= 0)
                    {
                        if (collects[i] == pickup)
                            redundant = true;
                        
                        i--;
                    }
                }
                
                if (!redundant)
                {
                    collects[collectsIndex] = pickup;
                    collectsIndex++;
                }
            }
            
            mag = sqrt((vX * vX) + (vY * vY));
            
            if (_bounceIndex > 0)
            {
                for (var i = 0; i < _bounceIndex; i++)
                {
                    hits[hitsIndex] = arg5[i];
                    hitsIndex++;
                }
                
                bounceCount++;
            }
            else if (instance_exists(wall) && mag >= 0.1)
            {
                var bmp;
                
                if (instance_exists(wall.owner))
                    bmp = wall.owner;
                else
                    bmp = wall;
                
                if (bmp.object_index == o33_CrystalBig || bmp.object_index == o33_GoldBoulder || bmp.object_index == o33_Fountain)
                {
                    bumpers[bumpersIndex] = bmp;
                    bumpersIndex++;
                }
                
                bounceCount++;
            }
            
            var hazard = collision_circle(pX, pY, radius - 1, o33_Hazard, false, true);
            
            if (hazard != -4)
            {
                if (hazard.active)
                {
                    hazard.active = false;
                    hazardHits++;
                }
            }
            
            if (firstBounceIndex == 999999 && hasBounced)
                firstBounceIndex = pathIndex;
            
            path[pathIndex][0] = pX;
            path[pathIndex][1] = pY;
            pathIndex++;
            
            if (bounceCount >= arg4)
                break;
        }
    }
    
    with (o33_Hazard)
        active = true;
    
    return ray;
}

enum UnknownEnum
{
    Value_2 = 2
}
