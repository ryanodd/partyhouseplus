function scrPetInit()
{
    if (instance_exists(oPet_Buddy))
        exit;
    
    instance_create_depth(0, 0, 0, oPet_Buddy);
}
