if (collision_line(x + 0, y + 48, x + 0, y - 100, o03_BasketBall, 0, 1))
    goalCheatCheck = true;

if (collision_line(x + 0, y + 48, x + 0, y + 1000, o03_BasketBall, 0, 1))
    goalCheatCheck = false;

if (goalCheatCheck)
{
    target = collision_line(x + 0, y + 48, x - 32, y + 48, o03_BasketBall, 0, 1);
    
    if (target)
    {
        goal = 1;
        goalNum += 1;
        
        repeat (5)
            scrFX(s03_Explode1, scrRandomRange(0.1, 0.5), x + scrRandomRange(-16, 16), y + scrRandomRange(-16, 16));
        
        goalCheatCheck = 0;
        
        with (target)
            alarm[0] = 60;
    }
}

if (goal)
    goal = 0;
