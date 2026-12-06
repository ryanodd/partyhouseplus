timer++;

if ((timer % 2) == 0)
    y--;

if (timer >= 40)
    instance_destroy();
