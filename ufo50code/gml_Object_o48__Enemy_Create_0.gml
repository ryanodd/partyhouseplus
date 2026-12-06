visible = false;

if (!instance_exists(o48_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
var atomX = floor(x / o48_Game.ATOM_WIDTH_PIX);
var atomY = floor(y / o48_Game.ATOM_HEIGHT_PIX);
var dim = (bboxRight() - bbox_left) + 1;
LEFT_BOUNDARY = (atomX * o48_Game.ATOM_WIDTH_PIX) + (0.5 * dim);
RIGHT_BOUNDARY = ((atomX + 1) * o48_Game.ATOM_WIDTH_PIX) - (0.5 * dim);
TOP_BOUNDARY = (atomY * o48_Game.ATOM_HEIGHT_PIX) + (0.75 * dim);
BOTTOM_BOUNDARY = ((atomY + 1) * o48_Game.ATOM_HEIGHT_PIX) - (0.5 * dim);
FRICTION = 0.05;
WILL_BOUNCE = false;
IGNORE_FRICTION = false;
state = 0;
moveDirection = DOWN;
shootDirection = DOWN;
faceDirection = DOWN;
pauseTimer = 0;
eating = false;
timer = scrChoose(0, 20, 40, 60, 80, 100);
temporary = true;
imageOffset = 0;
imageFrame = 0;
animationTimer = 0;
animationLength = 5;
displayXScale = 1;
hurtTimer = 0;
invincible = false;
invincibleTimer = 0;
heavy = false;
baitOnScreenPrev = -4;
baitOnScreen = -4;
disabled = false;
behavior = 0;
deathEvent = 0;
hp = 2;
moveSpeed = 0.4;
damage = 1;
resource = -1;
shootDistance = 88;
shoot4Way = false;
flying = false;
shrunk = false;
scrFlickerInit(id);
