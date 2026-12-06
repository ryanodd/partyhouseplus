if (counter++ >= propellorSpeed)
{
    counter = 0;
    propellorSpeed = max(propellorSpeed - 2, 3);
    propState = !propState;
}

image_index = (2 * animFrame) + propState;
