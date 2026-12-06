if (keyboard_check_pressed(ord("0")))
{
    with (o22__Player)
    {
        if (ai)
        {
            if (keyboard_check(vk_shift))
            {
                aiLevel -= 0.5;
                aiLevelStart -= 0.5;
            }
            else
            {
                aiLevel += 0.5;
                aiLevelStart += 0.5;
            }
        }
    }
}

if (keyboard_check_pressed(ord("1")))
{
    with (o22_PlayerL)
        scr22_AmmoChange(1);
}

if (keyboard_check_pressed(ord("2")))
{
    with (o22_PlayerR)
        scr22_AmmoChange(1);
}

if (keyboard_check_pressed(ord("4")))
{
    points[LT] = 7;
    scr22_Score(RT);
}

if (keyboard_check_pressed(ord("5")))
{
    points[RT] = 7;
    scr22_Score(LT);
}

if (keyboard_check_pressed(ord("6")))
{
    with (o22_PlayerL)
    {
        ai = true;
        aiLevel = 10;
    }
    
    with (o22_PlayerL2)
    {
        ai = true;
        aiLevel = 10;
    }
}

if (keyboard_check_pressed(ord("9")))
    state = STATE_VICTORY;
