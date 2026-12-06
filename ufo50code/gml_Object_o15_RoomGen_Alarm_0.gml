var n = rand(0, 3);

if (life == 0)
{
    if (x < (playX + (playWidth / 2)))
    {
        strTemp = "00c000000000c000000000c000000000c000000000c000000000c00000000EEEEEEEEE0000000000";
        instance_create(x + 128, y + 32, o15_EndDoor);
    }
    else
    {
        strTemp = "0000000c000000000c000000000c000000000c000000000c000000000c00EEEEEEEEE00000000000";
    }
}
else if (life == 1 && x > (playWidth * 3) && x < (playWidth * 4))
{
    if (x < (playX + (playWidth / 2)))
        strTemp = "L00000000000000000000000000000000000000000000000000000000000GGGGGGGGGG0000000000";
    else
        strTemp = "000000000R00000000000000000000000000000000000000000000000000GGGGGGGGGG0000000000";
}
else if (life == 2 && x > (playWidth * 3) && x < (playWidth * 4))
{
    if (x < (playX + (playWidth / 2)))
        strTemp = "00000000000000C00000000000000000000000000000C00000000000000000002200001100000011";
    else
        strTemp = "000000000000000C00000000000000000000000000000C0000000000000000002200001100000011";
}
else
{
    n = rand(0, 3);
    
    if (x < playWidth)
    {
        if (n == 0)
        {
            strTemp = "00000000100100000000000010000000000000000000001000100000000100000000000000100000";
        }
        else if (n == 1)
        {
            strTemp = "01000000000000000010000000000033333333330000000000000000000000012210000000000000";
        }
        else if (n == 2)
        {
            if (leftWall)
                strTemp = "11000000110000000000000000000022222301110000030000000003000000022222000000000000";
            else
                strTemp = "11000000110000000000000000000011102222220000300000000030000000222220000000000000";
        }
        else
        {
            strTemp = "00000000000000000100001100000000000000000000001110000000000000111000000000000000";
        }
    }
    else if (x < (playWidth * 2))
    {
        n = rand(0, 6);
        
        if (n == 0)
        {
            strTemp = "00002200000110000000000000022000000002200000001221000000000000000000001100000110";
        }
        else if (n == 1)
        {
            strTemp = "00002200000000000110022000000002200000001221000000000000000000000000000110000011";
        }
        else if (n == 2)
        {
            strTemp = "00002200000001221000000022000000002200000010220100000022000000002200001100220011";
        }
        else if (n == 3)
        {
            if (rand(1, 2) == 1)
                strTemp = "00000000000C000000000000000000000000000000000000C0000000000000000000001100000011";
            else
                strTemp = "000000000000000000C0000000000000000000000C00000000000000000000000000001100000011";
        }
        else if (n == 4)
        {
            strTemp = "000000000000Z0000Z00000000000000000000000000110000000000000002200002200000000000";
        }
        else if (n == 5)
        {
            if (rand(1, 2) == 1)
                strTemp = "00000000000000000Z00000022000000002200000010220001000022000000002222001100220000";
            else
                strTemp = "000000000000Z0000000000022000000002200001000220100000022000000222200000000220011";
        }
        else
        {
            strTemp = "00000000000001000000000000000000000000000100011000000000000000000000000000000100";
        }
    }
    else if (x < (playWidth * 3))
    {
        if (n == 0)
        {
            if (rand(1, 2) == 1)
                strTemp = "000000000000010000000000000001000000000000000F0000000000000000010000000000000100";
            else
                strTemp = "00000000000000001000100000000000000000000000F00000000000000000000010000010000000";
        }
        else if (n == 1)
        {
            if (rand(1, 2) == 1)
                strTemp = "00000000000000011111000000000000F000000000000000000000000F0000000000000000100000";
            else
                strTemp = "0000000000111110000000000000000000000F00000000000000F000000000000000000000010000";
        }
        else if (n == 2)
        {
            if (rand(1, 2) == 1)
                strTemp = "00000000000F00000000000000000000001100000000000000110000000000000000000000011111";
            else
                strTemp = "000000000000000000F0000000000000001100000000000000000000001100000000001111100000";
        }
        else
        {
            strTemp = "00000000000000000011011000000000000000000000111000000000000000000001101100000000";
        }
    }
    else if (x < (playWidth * 4))
    {
        if (n == 0)
        {
            strTemp = "00000000001100000110000000000000010000000000000100000000000001100000000000000011";
        }
        else if (n == 1)
        {
            if (rand(1, 2) == 1)
                strTemp = "00002200000000220000000122100000002200000100220010000022000000002200001000220001";
            else
                strTemp = "000000000000000000C0000000000000000000000C00000000000000000000000000001100000011";
        }
        else if (n == 2)
        {
            strTemp = "00000000000000000100000000000000F000000000000000000000000F0000000000001100000000";
        }
        else
        {
            strTemp = "00000000000000000100000000000000110000000000001110000000000000111000000000000000";
        }
    }
}

bounceChanceMax = 300;
bounceChance = bounceChanceMax;
coinBoxChanceMax = 200;
coinBoxChance = coinBoxChanceMax;

for (var j = 0; j < 8; j += 1)
{
    for (var i = 1; i < 11; i += 1)
    {
        var tile = string_char_at(strTemp, i + (j * 10));
        var xpos = x + ((i - 1) * 16);
        var ypos = y + (j * 16);
        
        if (tile == "0")
        {
            if (x < (playWidth * 3) && ypos > 1440)
            {
                if (rand(1, 100) == 1)
                    instance_create(xpos, ypos, o15__Coin);
            }
        }
        
        if (tile == "1")
        {
            if (life == lifeMax)
            {
                if (x > (playWidth * 2) && x < (playWidth * 3))
                    instance_create(xpos, ypos, o15_PlatBubble);
                else
                    instance_create(xpos, ypos, o15_PlatCloud);
            }
            else if (x < playWidth)
            {
                if (rand(1, bounceChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatBounce);
                    bounceChance = bounceChanceMax;
                }
                else if (rand(1, coinBoxChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatCoin);
                    coinBoxChance = coinBoxChanceMax;
                }
                else if (rand(1, 10) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatRock);
                }
                else
                {
                    instance_create(xpos, ypos, o15_PlatCloud);
                }
            }
            else if (x < (playWidth * 2))
            {
                if (rand(1, bounceChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatBounce);
                    bounceChance = bounceChanceMax;
                }
                else if (rand(1, coinBoxChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatCoin);
                    coinBoxChance = coinBoxChanceMax;
                }
                else if (rand(1, 20) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatBomb);
                }
                else if (rand(1, 10) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatRock);
                }
                else
                {
                    instance_create(xpos, ypos, o15_PlatCloud);
                }
            }
            else if (x < (playWidth * 3))
            {
                if (rand(1, bounceChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatBounce);
                    bounceChance = bounceChanceMax;
                }
                else if (rand(1, coinBoxChance) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatCoin);
                    coinBoxChance = coinBoxChanceMax;
                }
                else if (rand(1, 10) == 1)
                {
                    instance_create(xpos, ypos, o15_PlatRock);
                }
                else
                {
                    instance_create(xpos, ypos, o15_PlatBubble);
                }
            }
            else if (x < (playWidth * 4))
            {
                if (rand(1, 10) == 1)
                    instance_create(xpos, ypos, o15_PlatRock);
                else
                    instance_create(xpos, ypos, o15_PlatCloud);
            }
            
            if (life < lifeMax)
            {
                if (x < playWidth)
                {
                    if (rand(1, 30) == 1)
                        instance_create(xpos + 8, ypos + 16 + 8, o15_Bat);
                }
                else if (x < (playWidth * 2))
                {
                }
                else if (x < (playWidth * 3))
                {
                    if (rand(1, 30) == 1)
                        instance_create(xpos + 8, ypos + 16 + 8, o15_Jelly);
                }
            }
        }
        else if (tile == "2")
        {
            instance_create(xpos, ypos, o15_PlatRock);
            
            if (x < playWidth && life < lifeMax)
            {
                if (rand(1, 30) == 1)
                    instance_create(xpos + 8, ypos + 16 + 8, o15_Bat);
            }
        }
        else if (tile == "3")
        {
            instance_create(xpos, ypos, o15_PlatCrate);
            
            if (x < playWidth && life < lifeMax)
            {
                if (rand(1, 30) == 1)
                    instance_create(xpos + 8, ypos + 16 + 8, o15_Bat);
            }
        }
        else if (tile == "C")
        {
            instance_create(xpos, ypos, o15_CloudMine);
        }
        else if (tile == "Z")
        {
            instance_create(xpos, ypos, o15__Zapper);
        }
        else if (tile == "F")
        {
            if (x > (playWidth * 3) && x < (playWidth * 4))
                instance_create(xpos + 8, ypos + 8, o15_MetalPlat);
            else
                instance_create(xpos + 8, ypos + 8, o15_Fish);
        }
        else if (tile == "c")
        {
            instance_create(xpos, ypos, o15_Chain);
        }
        else if (tile == "E")
        {
            instance_create(xpos, ypos, o15_PlatEnd);
        }
        else if (tile == "G")
        {
            instance_create(xpos, ypos, o15_CloudGen);
        }
        else if (tile == "X")
        {
            instance_create(xpos, ypos, o15_EndPlatGen);
        }
        else if (tile == "L")
        {
            instance_create(xpos - 16, ypos - 16, o15_Elec);
            
            for (i = 0; i < 10; i++)
                instance_create(xpos + (16 * i), ypos - 16, o15__ElecZap);
        }
        else if (tile == "R")
        {
            var obj = instance_create(xpos + 16, ypos - 16, o15_Elec);
            obj.sprite_index = s15_ElecSideR;
            
            for (i = 0; i < 10; i++)
                instance_create(xpos - (16 * i), ypos - 16, o15__ElecZap);
        }
        
        if (bounceChance > 1)
            bounceChance -= 1;
        
        if (coinBoxChance > 1)
            coinBoxChance -= 1;
    }
}

if (leftWall)
{
    if (life != 0)
    {
        obj = instance_create(playX, y, o15_Sign);
        obj.val = ((1 + lifeMax) - life) + (lifeMax * (o15_Game.signLevel - 1));
    }
    
    var obj = instance_create(playX, y, o15_WallL);
    
    if (x < playWidth)
        obj.sprite_index = s15_Wall1L;
    else if (x < (playWidth * 2))
        obj.sprite_index = s15_Wall2L;
    else if (x < (playWidth * 3))
        obj.sprite_index = s15_Wall3L;
    else if (x < (playWidth * 4))
        obj.sprite_index = s15_Wall4L;
    
    if (life == 0)
    {
        obj = instance_create(playX, y - 32, o15_Ceiling);
        
        if (x < playWidth)
            obj.sprite_index = s15_Ceiling1;
        else if (x < (playWidth * 2))
            obj.sprite_index = s15_Ceiling2;
        else if (x < (playWidth * 3))
            obj.sprite_index = s15_Ceiling3;
        else if (x < (playWidth * 4))
            obj.sprite_index = s15_Ceiling4;
        
        o15_Game.borderY = y - 32;
    }
}
else
{
    var obj = instance_create(playX + 368 + 16, y, o15_WallL);
    obj.image_xscale = -1;
    
    if (x < playWidth)
        obj.sprite_index = s15_Wall1L;
    else if (x < (playWidth * 2))
        obj.sprite_index = s15_Wall2L;
    else if (x < (playWidth * 3))
        obj.sprite_index = s15_Wall3L;
    else if (x < (playWidth * 4))
        obj.sprite_index = s15_Wall4L;
}

if (life > 0)
{
    var newRoom = instance_create(x, y - sprite_height, o15_RoomGen);
    newRoom.life = life - 1;
}

instance_destroy();
