function scrPetInHouse()
{
    if (instance_exists(oPet_Buddy) && oPet_Buddy.x >= 176 && oPet_Buddy.y < 168)
        return true;
    
    return false;
}
