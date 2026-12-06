if (!verify(aimerID))
    exit;

if (!verify(o21_Camera))
    exit;

if (!verify(o21_Game))
    exit;

if (disableWaldorf)
    exit;

event_inherited();
aimerID.x = x + (AIMER_RADIUS * dcos(aimerAngle));
aimerID.y = y - (AIMER_RADIUS * dsin(aimerAngle));

if (state == ITEM_SELECT || state == HARPOONING || state == FLYING || state == SHOPPING || state == READING || state == SEARCHING || state == LISTENING)
{
    aimerID.visible = false;
}
else
{
    aimerID.visible = true;
    
    if (itemSel == ITEM_BEACH_BALL)
        aimerID.image_index = 1;
    else if (itemSel == ITEM_HARPOON)
        aimerID.image_index = 2;
    else
        aimerID.image_index = 0;
}

if (o21_Game.numPlayers == 1 && state != SEARCHING)
{
    cX = o21_Camera.x;
    cY = o21_Camera.y;
    var cRad = o21_Game.CAMERA_RADIUS;
    cX += deltaX;
    cY += deltaY;
    
    if (instance_number(o21_Beachball))
    {
        if (point_distance(x, y, o21_Beachball.x, o21_Beachball.y) >= cRad)
        {
            cX += o21_Beachball.deltaX;
            cY += o21_Beachball.deltaY;
            tX = o21_Beachball.x;
            tY = o21_Beachball.y;
            camSpeed = 1.5;
        }
    }
    else if (instance_number(o21_BeachBallMarker))
    {
        if (o21_BeachBallMarker.timer > 0)
        {
            tX = o21_BeachBallMarker.x;
            tY = o21_BeachBallMarker.y;
            camSpeed = 1.5;
        }
        else
        {
            __view_set(e__VW.Object, 0, -1);
            
            if (camera_get_view_x(view_get_camera(0)) > launchVX)
                set_xview(camera_get_view_x(view_get_camera(0)) - 6);
            
            if (camera_get_view_x(view_get_camera(0)) < launchVX)
                set_xview(camera_get_view_x(view_get_camera(0)) + 6);
            
            if (abs(camera_get_view_x(view_get_camera(0)) - launchVX) < 6)
                set_xview(launchVX);
            
            if (camera_get_view_y(view_get_camera(0)) > launchVY)
                set_yview(camera_get_view_y(view_get_camera(0)) - 6);
            
            if (camera_get_view_y(view_get_camera(0)) < launchVY)
                set_yview(camera_get_view_y(view_get_camera(0)) + 6);
            
            if (abs(camera_get_view_y(view_get_camera(0)) - launchVY) < 6)
                set_yview(launchVY);
            
            if (camera_get_view_x(view_get_camera(0)) == launchVX && camera_get_view_y(view_get_camera(0)) == launchVY)
            {
                with (o21_BeachBallMarker)
                    instance_destroy();
                
                __view_set(e__VW.Object, 0, o21_Camera);
                tX = x + (cRad * dcos(aimerAngle));
                tY = y - (cRad * dsin(aimerAngle));
                cX = tX;
                cY = tY;
                o21_Camera.x = round(cX);
                o21_Camera.y = round(cY);
            }
            
            exit;
        }
    }
    else if (state == SHOPPING)
    {
        tX = penguin.x + 16;
        tY = penguin.y - 16;
        camSpeed = 1.5;
    }
    else if (state == READING || state == LISTENING)
    {
        tX = x + 16;
        tY = y - 32;
        camSpeed = 1.5;
    }
    else if (onGround)
    {
        tX = x + (cRad * dcos(aimerAngle));
        tY = y - (cRad * dsin(aimerAngle));
        camSpeed = 1.5;
    }
    else
    {
        tX = x;
        tY = y;
        camSpeed = 1.5;
        
        if (state == RESCUED)
            camSpeed = 4;
    }
    
    if (cX > tX)
        cX -= camSpeed;
    
    if (cX < tX)
        cX += camSpeed;
    
    if (abs(cX - tX) < camSpeed)
        cX = tX;
    
    if (cY > tY)
        cY -= camSpeed;
    
    if (cY < tY)
        cY += camSpeed;
    
    if (abs(cY - tY) < camSpeed)
        cY = tY;
    
    o21_Camera.x = round(cX);
    o21_Camera.y = round(cY);
}

with (o21_Game)
{
    if (numPlayers == 2 && other.controller == 0)
    {
        if (verify(waldorf2))
        {
            if (other.y >= waldorf2.y)
                other.depth = 99;
            else
                other.depth = 101;
        }
    }
}

if (controller == 0)
    sprite_index = s21_Waldorf;
else
    sprite_index = s21_Waldorf2;

if (state == SEARCHING || state == READING || state == SHOPPING)
{
    animationTimer = 0;
    image_index = FRAME_SIT;
}

if (state == LISTENING)
{
    animationTimer = 0;
    
    if (!onGround)
        image_index = FRAME_FLAP1;
    else
        image_index = FRAME_SIT;
}
else if (state == FLYING)
{
    animationTimer++;
    
    if (propellerTime == PROPELLER_TIME)
        image_index = FRAME_SIT;
    else
        image_index = FRAME_FLAP1;
}
else if (onGround)
{
    if (state == HARPOONING)
    {
        animationTimer = 0;
        image_index = FRAME_SIT;
    }
    else if (state == ITEM_SELECT)
    {
        animationTimer = 0;
        image_index = FRAME_TURN1;
    }
    
    if (deltaX != 0 && (holdLeft || holdRight))
    {
        if (image_index != FRAME_WALK1 && image_index != FRAME_WALK2 && image_index != FRAME_WALK3)
        {
            animationTimer = 0;
            image_index = FRAME_WALK1;
        }
        
        animationTimer++;
        
        if (animationTimer == 6)
        {
            image_index = FRAME_WALK2;
        }
        else if (animationTimer == 12)
        {
            image_index = FRAME_WALK3;
        }
        else if (animationTimer >= 18)
        {
            image_index = FRAME_WALK1;
            animationTimer = 0;
        }
    }
    else if (curious)
    {
        if (image_index != FRAME_SIT && image_index != FRAME_TURN1 && image_index != FRAME_TURN2)
        {
            animationTimer = 0;
            image_index = FRAME_SIT;
        }
        
        animationTimer++;
        
        if (animationTimer == 16)
        {
            image_index = FRAME_TURN1;
        }
        else if (animationTimer == 32)
        {
            image_index = FRAME_TURN2;
        }
        else if (animationTimer == 48)
        {
            image_index = FRAME_TURN1;
        }
        else if (animationTimer >= 64)
        {
            image_index = FRAME_SIT;
            animationTimer = 0;
        }
    }
    else if (state == CHARGING)
    {
        animationTimer = 0;
        
        if (itemSel != ITEM_BEACH_BALL)
            image_index = FRAME_CHARGE;
        else
            image_index = FRAME_SIT;
    }
    else if (state == RESTING)
    {
        animationTimer = 0;
        image_index = FRAME_SIT;
    }
}
else if (balloon && state != FLAPPING && (holdLeft || holdRight))
{
    animationTimer = 0;
    image_index = FRAME_FLAP2;
}
else if (state == HARPOONING)
{
    animationTimer = 0;
    image_index = FRAME_FLAP1;
}
else if (state == JUMPING)
{
    animationTimer = 0;
    image_index = FRAME_FLAP1;
}
else if (state == FLAPPING)
{
    var imageShift = 0;
    
    if (!balloon)
    {
        if (holdRight && faceDirection == RIGHT)
            imageShift = FRAME_FLAP1_FWD - FRAME_FLAP1;
        
        if (holdLeft && faceDirection == LEFT)
            imageShift = FRAME_FLAP1_FWD - FRAME_FLAP1;
    }
    
    if (image_index != (FRAME_FLAP1 + imageShift) && image_index != (FRAME_FLAP2 + imageShift) && image_index != (FRAME_FLAP3 + imageShift))
    {
        animationTimer = 0;
        image_index = FRAME_FLAP1 + imageShift;
    }
    
    animationTimer++;
    var fDelta;
    
    if (deltaY < STRONG_FLAP_THRESHOLD)
        fDelta = 6;
    else
        fDelta = 3;
    
    if (animationTimer == fDelta)
    {
        image_index = FRAME_FLAP2 + imageShift;
    }
    else if (animationTimer == (fDelta * 2))
    {
        image_index = FRAME_FLAP3 + imageShift;
    }
    else if (animationTimer >= (fDelta * 3))
    {
        image_index = FRAME_FLAP1 + imageShift;
        animationTimer = 0;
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
