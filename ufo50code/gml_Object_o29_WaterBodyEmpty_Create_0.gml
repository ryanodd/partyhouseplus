event_inherited();
y += (16 * image_yscale);

for (var i = 0; i < numTops; i++)
{
    with (top[i])
        y += (16 * other.image_yscale);
}

image_yscale = 0;
state = EMPTY;
depth = 300;
