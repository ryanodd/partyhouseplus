if (subState == 0)
{
    subState++;
    scrTransition(15, 32, 0, -1, false);
    flapEnergySaved = 0;
    puffinsSaved = 0;
    keysSaved = 0;
    chestsSaved = 0;
    
    for (var i = 0; i < 7; i++)
        itemSaved[i] = 0;
    
    with (o21_Waldorf)
    {
        other.flapEnergySaved = flapEnergy;
        other.puffinsSaved = puffinCount;
        other.itemsSaved = items;
        other.keysSaved = keys;
        other.chestsSaved = chestsOpened;
        instance_destroy();
    }
    
    puffinDrop = false;
    puffinDropTimer = 0;
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        subState++;
        room_goto(rm21_Waldorf2);
        exit;
    }
}

if (subState == 2)
{
    scrBGM(bgm21_castle);
    subState++;
    scrTransition(15, 32, 0, -1, true);
    LEVEL_BOTTOM = room_height + 32;
    
    with (o21_Entrance)
        other.waldorf = instance_create(x + 16, y + 16, o21_Waldorf);
    
    with (waldorf)
    {
        puffinCount = other.puffinsSaved;
        flapEnergy = other.flapEnergySaved;
        items = other.itemsSaved;
        keys = other.keysSaved;
        chestsOpened = other.chestsSaved;
    }
    
    if (verify(waldorf) && verify(o21_Camera))
    {
        o21_Camera.x = waldorf.x;
        o21_Camera.y = waldorf.y;
        __view_set(e__VW.HBorder, 0, 170);
        __view_set(e__VW.VBorder, 0, 100);
        __view_set(e__VW.Object, 0, o21_Camera);
    }
    
    windDirection = 0;
    
    for (var i = 0; i < puffinsSaved; i++)
    {
        var newPuffin = instance_create(552 + (i * 16), 992, o21_Puffin);
        
        with (newPuffin)
        {
            faceDirection = -1;
            depth -= i;
        }
    }
    
    for (var i = -64; i < (room_width + 64); i += 64)
        instance_create(i, -16, o21_Ceiling);
    
    for (var i = 0; i <= room_height; i += 128)
    {
        instance_create(-16, i, o21_Boundary);
        instance_create(room_width, i, o21_Boundary);
    }
}

if (subState == 3)
{
    with (waldorf)
    {
        var trigger = instance_place(x, y, o21_FirstWalrusTrigger);
        
        if (verify(trigger) && state != HARPOONING)
        {
            deltaX = 0;
            
            if (x > (trigger.bbox_left + 8))
                x = trigger.bbox_left + 8;
            
            aX = x;
            faceDirection = 1;
            state = LISTENING;
            
            if (onGround)
                other.futureState = other.STATE_FINAL_SCENE;
        }
    }
    
    with (waldorf)
    {
        with (o21_PuffinTrigger)
        {
            if (other.x <= x && other.bbox_left - 16 && !o21_Game.puffinDrop)
            {
                o21_Game.puffinDrop = true;
                o21_Game.puffinDropTimer = 1;
            }
        }
    }
    
    var waitingPuffins = 0;
    var nextPuffin = -4;
    var mostLeftX = 10000;
    
    with (o21_Puffin)
    {
        if (state == WAITING)
        {
            waitingPuffins++;
            
            if (x < mostLeftX)
            {
                mostLeftX = x;
                nextPuffin = id;
            }
        }
    }
    
    if (puffinDropTimer)
    {
        puffinDropTimer--;
        
        if (puffinDropTimer == 0 && waitingPuffins > 0)
        {
            with (waldorf)
                puffinCount--;
            
            with (nextPuffin)
                state = LEAVING;
            
            puffinDropTimer = 64;
        }
    }
    
    if (shells != targetShells && (timer % 16) == 0)
    {
        scrSfx(soundCollectShell, 60);
        shells = approach(shells, targetShells, 1);
        
        with (waldorf)
        {
            var star = scrFX(s21_Star, 0.2, x, y);
            
            if (verify(star))
            {
                star.direction = (other.shells % 6) * 60;
                star.speed = 0.5;
            }
            
            star = scrFX(s21_Star, 0.2, x, y);
            
            if (verify(star))
            {
                star.direction = ((other.shells % 6) * 60) + 120;
                star.speed = 0.5;
            }
            
            star = scrFX(s21_Star, 0.2, x, y);
            
            if (verify(star))
            {
                star.direction = ((other.shells % 6) * 60) + 240;
                star.speed = 0.5;
            }
        }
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
