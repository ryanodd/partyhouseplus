if (hitDir == LEFT && abs(angle_difference(direction, 180)) < 45)
    spin = 0;
else if (hitDir == RIGHT && abs(angle_difference(direction, 0)) < 45)
    spin = 0;
else
    alarm[4] = 1;
