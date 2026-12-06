function scr29_ClearLevel()
{
    with (oJPlat___Wall)
        instance_destroy();
    
    with (o29_Player)
        instance_destroy();
    
    with (o29_Torpedo)
        instance_destroy();
    
    with (o29_PlayerParachute)
        instance_destroy();
    
    with (o29_PlayerDead)
        instance_destroy();
    
    with (o29_PlayerDeadNoPlat)
        instance_destroy();
    
    with (o29_PlayerStone)
        instance_destroy();
    
    with (o29_TorpedoCrashed)
        instance_destroy();
    
    with (o29_MotherShip)
        instance_destroy();
    
    with (o29_EnemyPatroller)
        instance_destroy();
    
    with (o29_EnemyFlyer)
        instance_destroy();
    
    with (o29_EnemyRammer)
        instance_destroy();
    
    with (o29_EnemyFish)
        instance_destroy();
    
    with (o29_EnemyDragon)
        instance_destroy();
    
    with (o29_EnemyRoller)
        instance_destroy();
    
    with (o29_Nest)
        instance_destroy();
    
    with (o29_Rollout)
        instance_destroy();
    
    with (o29_Laser)
        instance_destroy();
    
    with (o29_Flame)
        instance_destroy();
    
    with (o29_FlameUnlit)
        instance_destroy();
    
    with (o29_Plant)
        instance_destroy();
    
    with (o29_PlantBody)
        instance_destroy();
    
    with (o29_Bricks)
        instance_destroy();
    
    with (o29_FloorPlate)
        instance_destroy();
    
    with (o29_BlockGateClosed)
        instance_destroy();
    
    with (o29_BlockGateOpen)
        instance_destroy();
    
    with (o29_ExtraLives)
        instance_destroy();
    
    with (o29_CeilingStopper)
        instance_destroy();
    
    with (o29_Spikes)
        instance_destroy();
    
    with (o29_SpikesLeft)
        instance_destroy();
    
    with (o29_SpikesRight)
        instance_destroy();
    
    with (o29_GravityBlock)
        instance_destroy();
    
    with (o29_WoodenCrate)
        instance_destroy();
    
    with (o29_Checkpoint)
        triggered = false;
    
    with (o29_Faucet)
        instance_destroy();
    
    with (o29_Drain)
        instance_destroy();
    
    with (o29_Elevator)
        instance_destroy();
    
    with (o29_ElevatorNarrow)
        instance_destroy();
    
    with (o29_ElevatorRail)
        instance_destroy();
    
    tile_layer_delete(1000);
    return true;
}
