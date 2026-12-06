event_inherited();
image_speed = 0.2;
depth = 200;
direction = 90;
maxSpeed = 0.1;
speed = maxSpeed;
shotCountMax = 100;
shotCount = shotCountMax;
leftWall = true;
tx = -sprite_width;

if (sprite_index == s01_WallBlobR)
{
    leftWall = false;
    tx = sprite_height;
    direction = 270;
}

alarm[0] = rand(50, 100);
