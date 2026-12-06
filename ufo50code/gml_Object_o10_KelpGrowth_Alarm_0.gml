if (!scrOnScreenEx(16))
    exit;

if (currNum < maxNum)
{
    if (!place_meeting(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), o10_KelpGrowth) && !place_meeting(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), o10_Player) && !place_meeting(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), o10__Enemy))
    {
        image_index = 1;
        
        with (instance_create(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), o10_KelpGrowth))
        {
            image_angle = other.image_angle;
            currNum = other.currNum + 1;
            maxNum = other.maxNum;
            spawnedBy = other.spawnedBy;
        }
        
        with (o10__Item)
            set_depth();
    }
}

alarm[0] = 60;
