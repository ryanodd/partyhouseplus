function scrMenuNavigation()
{
    if (arrowLeftActive > 0)
        arrowLeftActive -= 1;
    
    if (arrowRightActive > 0)
        arrowRightActive -= 1;
    
    var _startSel = menuSel;
    
    if (keyboard_check_pressed(vk_up))
    {
        do
        {
            menuSel--;
            
            if (menuSel < 0)
                menuSel = menuSelBot;
        }
        until (itemSelectable[menuSel]);
    }
    else if (keyboard_check_pressed(vk_down))
    {
        do
        {
            menuSel++;
            
            if (menuSel > menuSelBot)
                menuSel = 0;
        }
        until (itemSelectable[menuSel]);
    }
    else if (pressUp)
    {
        do
        {
            menuSel--;
            
            if (menuSel < 0)
                menuSel = menuSelBot;
        }
        until (itemSelectable[menuSel]);
    }
    else if (pressDown)
    {
        do
        {
            menuSel++;
            
            if (menuSel > menuSelBot)
                menuSel = 0;
        }
        until (itemSelectable[menuSel]);
    }
    
    if (menuSel != _startSel)
    {
        seekingConfirmation = false;
        scrSfxLibrary(soundNavi[currentSoundSet]);
        return -1;
    }
    
    if (fire1pressed)
    {
        if (seekingConfirmation)
        {
            seekingConfirmation = false;
            return -1;
        }
        else
        {
            return -2;
        }
    }
    
    if (itemType[menuSel] == TYPE_DUAL || itemType[menuSel] == TYPE_DUAL_INT || itemType[menuSel] == TYPE_METER || itemType[menuSel] == TYPE_DUAL_CENTER)
    {
        var _numItems = array_length(itemValues[menuSel]);
        var _left = false;
        var _right = false;
        
        if (keyboard_check_pressed(vk_left) && _numItems > 1)
        {
            arrowLeftActive = arrowActiveMax;
            _left = true;
        }
        else if (pressLeft && _numItems > 1)
        {
            arrowLeftActive = arrowActiveMax;
            _left = true;
        }
        else if (keyboard_check_pressed(vk_enter))
        {
            itemIndex[menuSel]++;
            
            if (itemIndex[menuSel] > (array_length(itemValues[menuSel]) - 1))
            {
                if (itemType[menuSel] == TYPE_METER)
                    itemIndex[menuSel] = array_length(itemValues[menuSel]) - 1;
                else
                    itemIndex[menuSel] = 0;
            }
            
            return itemIndex[menuSel];
        }
        else if (keyboard_check_pressed(vk_right))
        {
            arrowRightActive = arrowActiveMax;
            _right = true;
        }
        else if ((pressRight && _numItems > 1) || fire2pressed)
        {
            if (pressRight)
                arrowRightActive = arrowActiveMax;
            
            _right = true;
        }
        
        if (_left)
        {
            itemIndex[menuSel]--;
            
            if (itemIndex[menuSel] < 0)
            {
                if (itemType[menuSel] == TYPE_METER)
                    itemIndex[menuSel] = 0;
                else
                    itemIndex[menuSel] = array_length(itemValues[menuSel]) - 1;
            }
            
            return itemIndex[menuSel];
        }
        else if (_right)
        {
            itemIndex[menuSel]++;
            trace("RIGHT", itemType[menuSel], itemIndex[menuSel], global.BG_GOLD, global.goldWins);
            
            if (itemIndex[menuSel] > (array_length(itemValues[menuSel]) - 1))
            {
                if (itemType[menuSel] == TYPE_METER)
                    itemIndex[menuSel] = array_length(itemValues[menuSel]) - 1;
                else
                    itemIndex[menuSel] = 0;
            }
            
            return itemIndex[menuSel];
        }
    }
    
    if (itemType[menuSel] == TYPE_DUAL_KEY || itemType[menuSel] == TYPE_DUAL_JOY || itemType[menuSel] == TYPE_DUAL_DETECT)
    {
        if (keyboard_check_pressed(vk_enter))
        {
            itemIndex[menuSel]++;
            
            if (itemIndex[menuSel] > (array_length(itemValues[menuSel]) - 1))
            {
                if (itemType[menuSel] == TYPE_METER)
                    itemIndex[menuSel] = array_length(itemValues[menuSel]) - 1;
                else
                    itemIndex[menuSel] = 0;
            }
            
            return itemIndex[menuSel];
        }
        else if (fire2pressed)
        {
            if (pressRight)
                arrowRightActive = arrowActiveMax;
            
            itemIndex[menuSel]++;
            
            if (itemIndex[menuSel] > (array_length(itemValues[menuSel]) - 1))
            {
                if (itemType[menuSel] == TYPE_METER)
                    itemIndex[menuSel] = array_length(itemValues[menuSel]) - 1;
                else
                    itemIndex[menuSel] = 0;
            }
            
            return itemIndex[menuSel];
        }
    }
    else if (itemType[menuSel] == TYPE_PLAYER)
    {
        if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(vk_right) || keyboard_check_pressed(vk_enter))
        {
            if (keyboard_check_pressed(vk_left))
                arrowLefttActive = arrowActiveMax;
            
            if (keyboard_check_pressed(vk_right))
                arrowRightActive = arrowActiveMax;
            
            itemIndex[menuSel] = !itemIndex[menuSel];
            return itemIndex[menuSel];
        }
        else if (pressLeft || pressRight || fire2pressed)
        {
            if (pressLeft)
                arrowLefttActive = arrowActiveMax;
            
            if (pressRight)
                arrowRightActive = arrowActiveMax;
            
            itemIndex[menuSel] = !itemIndex[menuSel];
            return itemIndex[menuSel];
        }
    }
    else if (itemType[menuSel] == TYPE_SINGLE)
    {
        if (keyboard_check_pressed(vk_enter))
            return itemIndex[menuSel];
        else if (fire2pressed)
            return itemIndex[menuSel];
    }
    else if (itemType[menuSel] == TYPE_SINGLE_CONFIRM)
    {
        if (seekingConfirmation)
        {
            if (keyboard_check_pressed(vk_enter))
            {
                seekingConfirmation = false;
                return itemIndex[menuSel];
            }
            
            if (fire2pressed)
            {
                seekingConfirmation = false;
                return itemIndex[menuSel];
            }
        }
        else if (keyboard_check_pressed(vk_enter))
        {
            scrSfxLibrary(soundWarn[currentSoundSet]);
            seekingConfirmation = true;
            return -1;
        }
        else if (fire2pressed)
        {
            scrSfxLibrary(soundWarn[currentSoundSet]);
            seekingConfirmation = true;
            return -1;
        }
    }
    
    return -1;
}
