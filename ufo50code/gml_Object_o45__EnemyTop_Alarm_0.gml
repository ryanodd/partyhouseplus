if ((speed > 0 || path_position > 0 || path_position < 1 || mode == 10 || mode == 9) && !instance_exists(oTextBox))
    walkAnimToggle = !walkAnimToggle;

if (mode == 10)
    alarm[0] = 10;
else
    alarm[0] = 20;
