scrRandomize(39);
worth = 50;
explosionType = 0;
state = -1;
t = 0;
init = false;
invincible = 0;
life = 1;
dFlash = 0;
lifer = false;
popin = false;
popcorn = true;
revenger = false;
muted = false;
soft = false;
autoControl = true;
ysp = 0;
mSpeed = 0;
photoType = 1;
photoed = false;
tPhoto = 0;
photoBy = 0;
tPhotoDamage = 0;
image_speed_photo = 99;
yDrawOffset = 0;
speed = 0;
direction = 180;
image_speed = 0;

switch (object_index)
{
    case o46_eAsteroid:
    case o46_eAsteroidBig:
        photoID = 1;
        break;
    
    case o46_eBean:
    case o46_eBean90:
        photoID = 2;
        break;
    
    case o46_eBella:
        photoID = 3;
        break;
    
    case o46_eBubblegun:
        photoID = 4;
        break;
    
    case o46_eCart:
    case o46_eCartDly:
        photoID = 5;
        break;
    
    case o46_eChopper:
    case o46_eChopperMini:
        photoID = 6;
        break;
    
    case o46_eConductor:
        photoID = 7;
        break;
    
    case o46_eCroiss:
        photoID = 8;
        break;
    
    case o46_eDinoegg:
        photoID = 9;
        break;
    
    case o46_eDinoface:
        photoID = 10;
        break;
    
    case o46_eDinolord:
        photoID = 11;
        break;
    
    case o46_eDisca:
        photoID = 12;
        break;
    
    case o46_eDolphin:
        photoID = 13;
        break;
    
    case o46_eDreamBody:
    case o46_eDreamHead:
    case o46_eDreamOrb:
        photoID = 14;
        break;
    
    case o46_eEgg:
        photoID = 15;
        break;
    
    case o46_eEggo:
        photoID = 16;
        break;
    
    case o46_eFruit:
        photoID = 17;
        break;
    
    case o46_eGhost:
        photoID = 18;
        break;
    
    case o46_eHomeboy:
        photoID = 19;
        break;
    
    case o46_eMine:
        photoID = 20;
        break;
    
    case o46_eMissile:
        photoID = 21;
        break;
    
    case o46_eMushroom:
        photoID = 22;
        break;
    
    case o46_ePatrolbot:
    case o46_ePatrolbotNode:
        photoID = 23;
        break;
    
    case o46_ePhantom:
    case o46_ePhantomFake:
    case o46_ePhantomFlip:
        photoID = 24;
        break;
    
    case o46_ePtero:
        photoID = 25;
        break;
    
    case o46_ePulsar:
        photoID = 26;
        break;
    
    case o46_eRailBomb:
        photoID = 27;
        break;
    
    case o46_eRaptor:
        photoID = 28;
        break;
    
    case o46_eRoger:
        photoID = 29;
        break;
    
    case o46_eSiner:
        photoID = 30;
        break;
    
    case o46_eSnail:
        photoID = 31;
        break;
    
    case o46_eSpear:
        photoID = 32;
        break;
    
    case o46_eSquid:
        photoID = 33;
        break;
    
    case o46_eSquirt:
        photoID = 34;
        break;
    
    case o46_eToadead:
        photoID = 35;
        break;
    
    case o46_eTorpedo:
        photoID = 36;
        break;
    
    case o46_eTrain:
        photoID = 37;
        break;
    
    case o46_eTrainCar:
    case o46_eTrainCarDummy:
        photoID = 38;
        break;
    
    case o46_eTurret1:
    case o46_eTurret2:
        photoID = 39;
        break;
    
    case o46_eWallBomb:
        photoID = 40;
        break;
    
    case o46_eXLifer01:
    case o46_eXLifer02:
    case o46_eXLifer03:
        photoID = 41;
    
    case o46_eZapp:
        photoID = 42;
    
    default:
        photoID = 0;
        photoName = "UNKNOWN";
        break;
}
