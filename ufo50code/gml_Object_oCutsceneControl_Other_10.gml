var _cont = true;

with (oCutsceneText)
{
    if (myScene <= other.sceneCurr && myMessage <= (other.messageCurr + 1))
    {
        event_user(0);
        other.messageCurr++;
        _cont = false;
        break;
    }
}

with (oCutsceneCredits)
{
    if (myScene <= other.sceneCurr && myMessage <= (other.messageCurr + 1))
    {
        event_user(0);
        other.messageCurr++;
        _cont = false;
        break;
    }
}

with (oCutsceneImage)
{
    if (visible && (myTime < myTimeTotal || (!image_loop && floor(image_index) != lerp(image_number - 1, 0, reversed) && image_speed != 0)))
    {
        if (myDelay > 0)
        {
            myDelay = 0;
            myTime = myTimeTotal;
            
            if (!image_loop && image_speed != 0)
                image_index = lerp(0, image_number - 1, reversed);
        }
        else
        {
            myTime = myTimeTotal;
            
            if (!image_loop && image_speed != 0)
                image_index = lerp(image_number - 1, 0, reversed);
        }
        
        _cont = false;
    }
}

if (_cont)
{
    with (oCutsceneImage)
    {
        if (myScene <= other.sceneCurr)
            instance_destroy();
    }
    
    sceneCurr++;
    messageCurr = 0;
    
    with (oCutsceneImage)
    {
        if (myScene == other.sceneCurr)
        {
            visible = true;
            
            if (image_speed != 0)
                image_index = lerp(0, image_number - 1, reversed);
        }
    }
    
    with (oCutsceneCredits)
    {
        if (myScene == other.sceneCurr)
        {
            _cont = false;
            event_user(0);
            break;
        }
    }
    
    with (oCutsceneText)
    {
        if (myScene == other.sceneCurr && myMessage == other.messageCurr)
        {
            _cont = false;
            event_user(0);
            break;
        }
    }
}

if (!instance_exists(oCutsceneImage) && !instance_exists(oCutsceneText) && !instance_exists(oCutsceneCredits) && (!instance_exists(oTextBox) || _cont) && !instance_exists(oDCut))
    event_user(2);
