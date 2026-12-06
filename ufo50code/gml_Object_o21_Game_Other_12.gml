if (subState == 0)
{
    subState = 1;
    
    with (o21_Waldorf)
    {
        disableWaldorf = true;
        holdSprite = sprite_index;
        holdFrame = 0;
        holdFace = faceDirection;
        holdX = x;
        holdY = y;
    }
    
    with (o21_Aimer)
        visible = false;
    
    var viewx = camera_get_view_x(view_get_camera(0));
    var viewy = camera_get_view_y(view_get_camera(0));
    penguinPlat = instance_position(viewx + 192 + 16, viewy + 104 + 8, o21_Platform);
    
    if (!verify(penguinPlat))
        penguinPlat = instance_create(viewx + 192, viewy + 104, o21_PlatformDisintegrating);
    
    penguinRef = instance_create(penguinPlat.x, penguinPlat.y - 32, o21_Penguin);
    scrTransition(4, 32, 0, -1, true);
}

if (subState == 1)
{
    if (scrTransitionDone())
        subState++;
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        scrSfx(soundCountIn, 20);
        penguinSpeech = instance_create(penguinPlat.x - 24, penguinPlat.y - 32, o21_PenguinSpeech);
        stateTimer = 0;
        subState++;
    }
}

if (subState == 3)
{
    with (penguinRef)
        image_index = 1;
    
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        stateTimer = 0;
        subState++;
    }
}

if (subState == 4)
{
    with (penguinRef)
        image_index = 0;
    
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        scrSfx(soundCountIn, 20);
        stateTimer = 0;
        subState++;
    }
}

if (subState == 5)
{
    with (penguinRef)
        image_index = 1;
    
    with (penguinSpeech)
        image_index = 1;
    
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        stateTimer = 0;
        subState++;
    }
}

if (subState == 6)
{
    with (penguinRef)
        image_index = 0;
    
    with (penguinSpeech)
        image_index = 1;
    
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        scrBGM(bgm21_battle);
        stateTimer = 0;
        subState++;
    }
}

if (subState == 7)
{
    with (penguinRef)
    {
        scrFX(s21_CloudPuff, 0.2, x + 16, y);
        scrFX(s21_CloudPuff, 0.2, x + 16, y + 16);
        scrFX(s21_CloudPuff, 0.2, x + 16, y + 32);
        instance_destroy();
    }
    
    with (penguinPlat)
        instance_destroy();
    
    with (penguinSpeech)
        image_index = 2;
    
    with (o21_Waldorf)
        disableWaldorf = false;
    
    futureState = STATE_PLAY;
}
