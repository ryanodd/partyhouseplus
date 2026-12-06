scrGetInput(0);

if (skipfull && (fire1pressed || fire2pressed))
{
    musicPersists = false;
    event_user(2);
    exit;
}

if (textBoxPresent && !instance_exists(oTextBox))
{
    event_user(0);
}
else if (fire2)
{
    skipping++;
    
    if (skipping >= 60)
    {
        if (instance_exists(oCutsceneCredits))
        {
            with (oCutsceneText)
                instance_destroy();
            
            with (oCutsceneImage)
                instance_destroy();
            
            with (oTextBox)
                instance_destroy();
            
            with (oCutsceneCredits)
                event_user(0);
            
            skipping = 0;
        }
        else
        {
            musicPersists = false;
            event_user(2);
        }
    }
}
else
{
    skipping = 0;
}

slideTime--;
var _scene_end = false;

with (oCutsceneImage)
{
    if (visible)
    {
        if (((!image_loop && floor(image_index) == lerp(image_number - 1, 0, reversed)) || (!image_loop && image_speed == 0) || image_loop) && myTime == myTimeTotal)
            _scene_end = true;
    }
}

with (oTextBox)
{
    if (currStr > 3)
    {
        if (other.slideTime <= 0)
            _scene_end = true;
        else
            _scene_end = false;
    }
    else
    {
        other.slideTime = 120;
        _scene_end = false;
    }
}

with (oDCut)
{
    _scene_end = false;
    other.slideTime = 60;
}

if (slideTime <= -60 && !instance_exists(oCutsceneImage) && !instance_exists(oCutsceneText) && !instance_exists(oCutsceneCredits) && !instance_exists(oTextBox) && !instance_exists(oDCut))
{
    event_user(0);
    _scene_end = true;
}

if (sceneCurr <= (array_length(endBehavior) - 1) && _scene_end)
{
    switch (endBehavior[sceneCurr])
    {
        case 5:
            _scene_end = true;
            
            with (oCutsceneImage)
            {
                if (visible)
                {
                    if (!image_loop && floor(image_index) != lerp(image_number - 1, 0, reversed) && image_speed != 0)
                        _scene_end = false;
                    
                    if (myTime != myTimeTotal)
                        _scene_end = false;
                }
            }
            
            if (_scene_end)
            {
                with (oTextBox)
                    instance_destroy();
                
                event_user(0);
            }
            
            break;
        
        case 3:
            if (!instance_exists(oTextBox))
                event_user(0);
            
            break;
        
        default:
            break;
    }
}

textBoxPresent = instance_exists(oTextBox);
