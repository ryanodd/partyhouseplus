depth = 400 - y;
faceDirection = moveDirection;

if (faceDirection == DOWN || faceDirection == DOWN_RIGHT || faceDirection == UP_RIGHT)
    image_xscale = -1 * abs(image_xscale);
else if (faceDirection == UP || faceDirection == DOWN_LEFT || faceDirection == UP_LEFT)
    image_xscale = abs(image_xscale);
