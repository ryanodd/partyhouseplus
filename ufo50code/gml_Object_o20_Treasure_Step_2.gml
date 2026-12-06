timer++;
depth = 500 - y;

if (count > ENERGY_THRESHOLD)
    count = ENERGY_THRESHOLD;

if (count == ENERGY_THRESHOLD)
    image_index = (round(timer / 8) % 2) + 2;
else
    image_index = count - 1;
