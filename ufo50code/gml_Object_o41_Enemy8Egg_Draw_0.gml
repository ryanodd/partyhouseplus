if (timer >= 720)
    xShake = scrChoose(-1, 0, 1);
else
    xShake = 0;

scrFlicker(id, 16777215, 6, 6, x + xShake, y, 1, 1, 0);
