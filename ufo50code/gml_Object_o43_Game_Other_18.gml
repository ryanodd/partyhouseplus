if (subState == 0)
{
    subState = 1;
    
    with (a1)
    {
        var standIn = instance_create(x, y, o43_Draftable);
        standIn.depth = -1;
        standIn.sprite_index = sprite_index;
        standIn.image_index = image_index;
        standIn.crying = true;
        standIn.timer = animationTimer;
        standIn.charID = charID;
        visible = false;
    }
    
    with (a2)
    {
        var standIn = instance_create(x, y, o43_Draftable);
        standIn.depth = -1;
        standIn.sprite_index = sprite_index;
        standIn.image_index = image_index;
        standIn.crying = true;
        standIn.timer = animationTimer;
        standIn.charID = charID;
        visible = false;
    }
    
    scrTransition(14, 32, 0, 0, false);
}

if (subState == 1)
{
    if (scrTransitionDone())
        subState = 2;
}

if (subState == 2)
{
    if (fire2pressed)
    {
        subState = 3;
        scrTransition(-1, 24, 0, -2, false);
    }
}

if (subState == 3)
{
    if (scrTransitionDone())
    {
        with (o43_Draftable)
            instance_destroy();
        
        if (useDraft)
            futureState = STATE_DRAFT;
        else
            futureState = STATE_FREE_PICK;
    }
}
