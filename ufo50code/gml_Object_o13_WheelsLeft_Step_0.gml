if (frozen)
    exit;

if (!verify(o13_Game))
    exit;

if (o13_Game.trainSpeed == o13_Game.TRAIN_SPEED)
    image_speed = o13_Game.TRAIN_WHEEL_SPEED;

if (o13_Game.trainSpeed == o13_Game.TRAIN_FAST_SPEED)
    image_speed = o13_Game.TRAIN_WHEEL_FAST_SPEED;
