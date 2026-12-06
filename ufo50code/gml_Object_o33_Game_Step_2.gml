var _oldCameraX = cameraX;
var _oldCameraY = cameraY;

if (state == STATE_PLAY)
{
    if (!instance_exists(o33_Camera))
        exit;
    
    if (subState == SUB_INIT)
    {
        __view_set(e__VW.HBorder, 0, 188);
        __view_set(e__VW.VBorder, 0, 104);
        
        if (instance_exists(o33_Camera))
        {
            __view_set(e__VW.Object, 0, o33_Camera);
            
            if (instance_exists(currUnit))
            {
                o33_Camera.x = currUnit.x + currUnit.radius;
                o33_Camera.y = currUnit.y + currUnit.radius;
            }
        }
        
        cTargetX = x;
        cTargetY = y;
        cSpeed = 0;
        cameraX = o33_Camera.x;
        cameraY = o33_Camera.y;
    }
    else if (scout)
    {
        if (aiTurn)
            scrGetInput(0);
        
        if (holdLeft)
            cTargetX -= 4;
        else if (holdRight)
            cTargetX += 4;
        
        if (holdUp)
            cTargetY -= 4;
        else if (holdDown)
            cTargetY += 4;
        
        cSpeed = 4;
        holdUp = false;
        holdDown = false;
        holdLeft = false;
        holdRight = false;
        pressUp = false;
        pressDown = false;
        pressLeft = false;
        pressRight = false;
        fire1 = false;
        fire2 = false;
        fire1pressed = false;
        fire2pressed = false;
        pressDown = false;
        pressUp = false;
        pressLeft = false;
        pressRight = false;
    }
    else if ((subState == SUB_TURN_START || subState == SUB_CHOOSE) && msgTimer == 0)
    {
        if (instance_exists(currUnit) && !aiTurn)
        {
            cTargetX = true_round(currUnit.pX);
            cTargetY = true_round(currUnit.pY);
            cSpeed = 21;
        }
        
        if (instance_exists(currUnit) && aiTurn)
        {
            var sightRange = 92;
            cTargetX = true_round(currUnit.pX + (dcos(currUnit.prevAimAngle) * sightRange));
            cTargetY = true_round(currUnit.pY - (dsin(currUnit.prevAimAngle) * sightRange));
            cSpeed = 21;
        }
    }
    else if (subState == SUB_AIM || subState == SUB_CHARGE_START || subState == SUB_CHARGE)
    {
        if (instance_exists(currUnit))
        {
            var sightRange = 92;
            cTargetX = true_round(currUnit.pX + (dcos(aimerAngle) * sightRange));
            cTargetY = true_round(currUnit.pY - (dsin(aimerAngle) * sightRange));
            cSpeed = 4;
            
            if (SUB_AIM && aiTurn && shotStep == 0)
                cSpeed = 21;
        }
    }
    else if (subState == SUB_ACTION)
    {
        camFollowTimer++;
        
        with (o33___Ball)
        {
            var add = false;
            
            if (mag > 0)
            {
                add = true;
                
                for (var i = 0; i < array_length(other.unitsInAction); i++)
                {
                    if (other.unitsInAction[i] == id)
                        add = false;
                }
            }
            
            if (add)
                other.unitsInAction[array_length(other.unitsInAction)] = id;
        }
        
        var totalX = 0;
        var totalY = 0;
        var totalSpeed = 0;
        var totalUnits = array_length(unitsInAction);
        
        for (var i = 0; i < totalUnits; i++)
        {
            if (instance_exists(unitsInAction[i]))
            {
                totalX += (unitsInAction[i].x + unitsInAction[i].radius);
                totalY += (unitsInAction[i].y + unitsInAction[i].radius);
                totalSpeed += unitsInAction[i].mag;
            }
        }
        
        cTargetX = true_round(totalX / totalUnits);
        cTargetY = true_round(totalY / totalUnits);
        cSpeed = (totalSpeed / totalUnits) - CAM_SLOW_FOLLOW;
        
        if (cSpeed < 2)
            cSpeed = 2;
        
        if (shotMode == UnknownEnum.Value_1 && instance_exists(currUnit))
        {
            var unitX = currUnit.x + currUnit.radius;
            var unitY = currUnit.y + currUnit.radius;
            
            if ((cTargetX - unitX) > 180)
                cTargetX = unitX + 180;
            
            if ((cTargetX - unitX) < -180)
                cTargetX = unitX - 180;
            
            if ((cTargetY - unitY) > 96)
                cTargetY = unitY + 96;
            
            if ((cTargetY - unitY) < -96)
                cTargetY = unitY - 96;
        }
        
        if (shotMode == UnknownEnum.Value_2 && instance_exists(projectile))
        {
            var projX = projectile.x + 7;
            var projY = projectile.y + 7;
            
            if ((cTargetX - projX) > 180)
                cTargetX = projX + 180;
            
            if ((cTargetX - projX) < -180)
                cTargetX = projX - 180;
            
            if ((cTargetY - projY) > 96)
                cTargetY = projY + 96;
            
            if ((cTargetY - projY) < -96)
                cTargetY = projY - 96;
        }
        
        if (array_length(unitsInAction) == 1 && instance_exists(unitsInAction[0]))
        {
            if (!unitsInAction[0].hasBounced)
            {
                var distToTarget = point_distance(cameraX, cameraY, cTargetX, cTargetY);
                var cNextTargetX = unitsInAction[0].x + unitsInAction[0].radius + unitsInAction[0].vX;
                var cNextTargetY = unitsInAction[0].y + unitsInAction[0].radius + unitsInAction[0].vY;
                var distToNextTarget = point_distance(cameraX, cameraY, cNextTargetX, cNextTargetY);
                
                if (distToNextTarget < distToTarget && abs(distToNextTarget - distToTarget) >= 1)
                {
                    cTargetX = true_round(cameraX);
                    cTargetY = true_round(cameraY);
                    cSpeed = 0;
                }
            }
        }
    }
    else if (subState == SUB_TURN_END)
    {
        if (stateTimer == 1 && instance_exists(currUnit))
        {
            cTargetX = true_round(currUnit.pX);
            cTargetY = true_round(currUnit.pY);
            cSpeed = 21;
        }
        else
        {
            cTargetX = true_round(cameraX);
            cTargetY = true_round(cameraY);
            cSpeed = 0;
        }
    }
    
    if (cTargetX < 192)
        cTargetX = 192;
    
    if (cTargetX > (room_width - 192))
        cTargetX = room_width - 192;
    
    if (cTargetY < 108)
        cTargetY = 108;
    
    if (cTargetY > (room_height - 108))
        cTargetY = room_height - 108;
    
    if (snapback)
    {
        cSpeed = 12;
        
        if (cameraX == cTargetX && cameraY == cTargetY)
            snapback = false;
    }
    
    var cameraDir = point_direction(cameraX, cameraY, cTargetX, cTargetY);
    cameraX += (cSpeed * dcos(cameraDir));
    cameraY += (-cSpeed * dsin(cameraDir));
    cTargetDist = point_distance(cameraX, cameraY, cTargetX, cTargetY);
    
    if (cTargetDist <= cSpeed)
    {
        cameraX = cTargetX;
        cameraY = cTargetY;
    }
    
    o33_Camera.x = true_round(cameraX);
    o33_Camera.y = true_round(cameraY);
}

if (_oldCameraX != cameraX || _oldCameraY != cameraY || scout)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    with (o33__Unit)
    {
        if (x < (_xview - 64) || x > (_xview + 384 + 64) || y < (_yview - 64) || y > (_yview + 216 + 64))
            visible = false;
        else
            visible = true;
    }
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
