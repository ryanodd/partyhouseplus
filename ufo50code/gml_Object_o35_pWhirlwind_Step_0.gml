aliveTime += 1;
y = lerp(ystart, 132, clamp(aliveTime / 45, 0, 1));
x = xstart + lengthdir_y(64 - (aliveTime * 0.4), aliveTime * 5);
image_index = ceil(lerp(58, 54, clamp(aliveTime / 45, 0, 1)));
image_xscale = lerp(-1, 1, (current_time div 250) % 2);

with (o35__Enemy)
{
    if (abs(x - other.x) < 32 && abs(y - (other.y + 16)) < 64)
    {
        if (state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8)
        {
            if (inForeground && floor(other.image_index) == 58)
            {
                state = UnknownEnum.Value_8;
                animCount = 60;
            }
            else if (!inForeground && floor(other.image_index) <= 57)
            {
                isWhirled = 120;
            }
        }
    }
}

if (aliveTime >= 45)
    instance_destroy();

enum UnknownEnum
{
    Value_7 = 7,
    Value_8
}
