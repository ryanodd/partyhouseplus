with (o10_BigBlock)
{
    if (id != other.id && (place_meeting(x + 16, y, other.id) || place_meeting(x - 16, y, other.id) || place_meeting(x, y + 16, other.id) || place_meeting(x, y - 16, other.id)))
        alarm[2] = 2;
}

if (!fxDest)
    exit;

if (!(o10_Game.blocksBusted[roomId] & (1 << blockId)))
    o10_Game.blocksBusted[roomId] += 1 << blockId;

var i = 0;

while (i < 360)
{
    with (instance_create(x + lengthdir_x(16, i), y + lengthdir_y(16, i), o10_fxBubbleSmall))
    {
        speed = 1 + scrIRandom(2);
        life = 30 + scrIRandom(10);
        collide = false;
    }
    
    with (instance_create(x + lengthdir_x(8, i * 3), y + lengthdir_y(8, i * 3), oFX_Delay))
    {
        alarm[0] = (i / 360) * 5;
        createSpr = sFX_ExplosionSmall;
        createDir = i * 3;
        createSpd = 1;
    }
    
    i += (20 + scrIRandom(20));
}

for (i = 45; i < 360; i += 90)
{
    with (instance_create(x + 16 + lengthdir_x(16, i), y + 16 + lengthdir_y(16, i), oFX_TimedSprite))
    {
        flicker = true;
        alarm[0] = 60;
        direction = i;
        speed = 3;
        friction = 0.1;
        
        if (room == rm10_SubHunt)
            sprite_index = s10_FakeWall01;
        else if (room == rm10_SubHunt2)
            sprite_index = s10_FakeWall03;
        else if (room == rm10_SubHunt3)
            sprite_index = s10_FakeWall04;
        
        image_speed = 0;
        
        if (i == 45)
            image_index = 3;
        else if (i == 135)
            image_index = 1;
        else if (i == 225)
            image_index = 7;
        else if (i == 315)
            image_index = 9;
    }
}
