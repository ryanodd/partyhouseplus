if (disableAll)
    exit;

if ((timer % floor(spinSpeed)) == 0)
    imageAngle += (90 * spinDir);
