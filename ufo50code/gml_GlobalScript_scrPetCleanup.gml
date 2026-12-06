function scrPetCleanup()
{
    with (oPet_Buddy)
        instance_destroy();
    
    with (oPet_Item)
        instance_destroy();
    
    with (oPet_Node)
        instance_destroy();
    
    with (oPet_TempObject)
        instance_destroy();
}
