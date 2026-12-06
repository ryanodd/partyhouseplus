if (!verify(oGame))
    exit;

if (o39__Game.state == 99 || instance_exists(o39_tensionBG) == true || oGame.fadeOut == true || oGame.fadeIn == true)
    visible = false;
else
    visible = true;
