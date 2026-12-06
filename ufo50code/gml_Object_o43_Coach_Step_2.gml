if (!o43_Game)
    exit;

var currentBags = instance_number(o43_BeanbagSliding) + instance_number(o43_Beanbag) + instance_number(o43_BeanbagPassed) + instance_number(o43_SpecialFlaming) + instance_number(o43_SpecialBoomerang) + instance_number(o43_SpecialBomb);

with (o43_SpecialWave)
{
    if (beanbagCarrier)
        currentBags++;
}

with (o43_Athlete)
    currentBags += hasBeanbag;

if (o43_Game.shotClock >= o43_Game.SHOT_CLOCK_MAX)
{
    var team1count = 0;
    var team2count = 0;
    
    with (o43_Beanbag)
    {
        if (x < 192)
            team1count++;
        else
            team2count++;
    }
    
    with (o43_Athlete)
    {
        if (team == 1 && hasBeanbag)
            team1count++;
        else if (team == 2 && hasBeanbag)
            team2count++;
    }
    
    if (team1count == team2count)
        objectToThrow = scrChoose(GEARS_FOR_TEAM1, GEARS_FOR_TEAM2);
    else if (team1count >= team2count)
        objectToThrow = GEARS_FOR_TEAM1;
    else
        objectToThrow = GEARS_FOR_TEAM2;
}
else if (currentBags < o43_Game.bagsInPlay && sprite_index != s43_CoachThrow)
{
    objectToThrow = BEANBAG;
    o43_Game.shotClock = 0;
}

if (objectToThrow == GEARS_FOR_TEAM1 || objectToThrow == GEARS_FOR_TEAM2)
{
    sprite_index = s43_CoachThrow;
    image_index = 0;
    image_speed = 0;
    
    if (o43_Game.shotClock < o43_Game.SHOT_CLOCK_MAX)
    {
        objectToThrow = false;
        o43_Game.shotClock = 0;
        sprite_index = s43_Coach;
        image_index = 0;
    }
    
    if (o43_Game.shotClock >= (o43_Game.SHOT_CLOCK_MAX + 180))
    {
        scrSfx(o43_Game.soundSpecialActionMagnet, 100);
        var xPos;
        
        if (objectToThrow == GEARS_FOR_TEAM2)
            xPos = 336;
        else
            xPos = 32;
        
        for (var i = 64; i <= 176; i += 16)
        {
            var gear = instance_create(xPos, i, o43_Punisher);
            
            with (gear)
            {
                if (other.objectToThrow == other.GEARS_FOR_TEAM2)
                    gear.moveDir = LEFT;
                else
                    gear.moveDir = RIGHT;
                
                delayTimer = 1;
            }
        }
        
        objectToThrow = false;
        o43_Game.shotClock = 0;
        sprite_index = s43_Coach;
        image_index = 0;
    }
}
else if (objectToThrow && sprite_index != s43_CoachThrow)
{
    sprite_index = s43_CoachThrow;
    image_index = 0;
    image_speed = 0.1;
}

if (sprite_index == s43_CoachThrow && (image_index + image_speed) >= image_number)
{
    if (objectToThrow == BEANBAG)
    {
        var object = instance_create(192, y + 6, o43_BeanbagSliding);
        
        if (verify(object))
        {
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 12;
            object.deltaZ = 4;
            object.SCORE_OBJECT = true;
            object.KNOCKDOWN_OBJECT = true;
            
            if (o43_Game.favor[1] && !o43_Game.favor[2])
            {
                object.x -= 20;
                object.aX -= 20;
            }
            
            if (o43_Game.favor[2] && !o43_Game.favor[1])
            {
                object.x += 20;
                object.aX += 20;
            }
            
            with (o43_Game)
                shotClock = 0;
        }
    }
    
    if (objectToThrow == GATORADE)
    {
        var object = instance_create(192, y + 6, o43_Gatorade);
        
        if (verify(object))
        {
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 12;
            object.deltaZ = 4;
        }
    }
    
    if (objectToThrow == GATORADE_FOR_TEAM1 || objectToThrow == GATORADE_FOR_BOTH)
    {
        var object = instance_create(172, y + 6, o43_Gatorade);
        
        if (verify(object))
        {
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 12;
            object.deltaZ = 4;
        }
    }
    
    if (objectToThrow == GATORADE_FOR_TEAM2 || objectToThrow == GATORADE_FOR_BOTH)
    {
        var object = instance_create(212, y + 6, o43_Gatorade);
        
        if (verify(object))
        {
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 12;
            object.deltaZ = 4;
        }
    }
    
    if (objectToThrow == BALLOON_FOR_TEAM1 || objectToThrow == BALLOON_FOR_BOTH)
    {
        var object = instance_create(184, y + 6, o43_WaterBalloon);
        
        if (verify(object))
        {
            object.deltaX = scrIRandomRange(-4, -1);
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 20;
            object.deltaZ = 4.5;
        }
    }
    
    if (objectToThrow == BALLOON_FOR_TEAM2 || objectToThrow == BALLOON_FOR_BOTH)
    {
        var object = instance_create(200, y + 6, o43_WaterBalloon);
        
        if (verify(object))
        {
            object.deltaX = scrIRandomRange(1, 4);
            object.deltaY = scrIRandomRange(2, 4);
            object.inAir = true;
            object.zHeight = 20;
            object.deltaZ = 4.5;
        }
    }
    
    objectToThrow = false;
    sprite_index = s43_Coach;
    image_index = 0;
}
