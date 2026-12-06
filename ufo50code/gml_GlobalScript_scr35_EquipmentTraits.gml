function scr35_EquipmentTraits(arg0)
{
    var _info_array;
    _info_array[0] = -1;
    
    switch (arg0)
    {
        case UnknownEnum.Value_0:
            _info_array[0] = scrString("weapon_dagger");
            _info_array[1] = 0;
            _info_array[2] = 5;
            _info_array[3] = 15;
            _info_array[4] = 0;
            _info_array[5] = 3;
            _info_array[6] = 1;
            _info_array[7] = s35_wDagger_Equipped;
            _info_array[8] = 67;
            break;
        
        case UnknownEnum.Value_1:
            _info_array[0] = scrString("weapon_rapier");
            _info_array[1] = 0;
            _info_array[2] = 7;
            _info_array[3] = 12;
            _info_array[4] = 3;
            _info_array[5] = 3;
            _info_array[6] = 0.9;
            _info_array[7] = s35_wRapier_Equipped;
            _info_array[8] = 2;
            break;
        
        case UnknownEnum.Value_2:
            _info_array[0] = scrString("weapon_club");
            _info_array[1] = 0;
            _info_array[2] = 6;
            _info_array[3] = 12;
            _info_array[4] = 5;
            _info_array[5] = 4;
            _info_array[6] = 0.85;
            _info_array[7] = s35_wClub_Equipped;
            _info_array[8] = 4;
            break;
        
        case UnknownEnum.Value_3:
            _info_array[0] = scrString("weapon_bone_club");
            _info_array[1] = 0;
            _info_array[2] = 8;
            _info_array[3] = 13;
            _info_array[4] = 3;
            _info_array[5] = 5;
            _info_array[6] = 0.65;
            _info_array[7] = s35_wOrcClub_Equipped;
            _info_array[8] = 68;
            break;
        
        case UnknownEnum.Value_4:
            _info_array[0] = scrString("weapon_orc_club");
            _info_array[1] = 0;
            _info_array[2] = 10;
            _info_array[3] = 12;
            _info_array[4] = 5;
            _info_array[5] = 6;
            _info_array[6] = 0.75;
            _info_array[7] = s35_wOrcClub_Equipped;
            _info_array[8] = 96;
            break;
        
        case UnknownEnum.Value_5:
            _info_array[0] = scrString("weapon_longsword");
            _info_array[1] = 0;
            _info_array[2] = 10;
            _info_array[3] = 22;
            _info_array[4] = 6;
            _info_array[5] = 10;
            _info_array[6] = 0.8;
            _info_array[7] = s35_wLongsword_Equipped;
            _info_array[8] = 8;
            break;
        
        case UnknownEnum.Value_6:
            _info_array[0] = scrString("weapon_mace");
            _info_array[1] = 0;
            _info_array[2] = 10;
            _info_array[3] = 22;
            _info_array[4] = 8;
            _info_array[5] = 12;
            _info_array[6] = 0.75;
            _info_array[7] = s35_wMace_Equipped;
            _info_array[8] = 4;
            break;
        
        case UnknownEnum.Value_7:
            _info_array[0] = scrString("weapon_claymore");
            _info_array[1] = 0;
            _info_array[2] = 13;
            _info_array[3] = 20;
            _info_array[4] = 8;
            _info_array[5] = 13;
            _info_array[6] = 0.7;
            _info_array[7] = s35_wClaymore_Equipped;
            _info_array[8] = 256;
            break;
        
        case UnknownEnum.Value_8:
            _info_array[0] = scrString("weapon_partisan");
            _info_array[1] = 0;
            _info_array[2] = 9;
            _info_array[3] = 18;
            _info_array[4] = 8;
            _info_array[5] = 10;
            _info_array[6] = 0.65;
            _info_array[7] = s35_wPartisan_Equipped;
            _info_array[8] = 128;
            break;
        
        case UnknownEnum.Value_9:
            _info_array[0] = scrString("weapon_warhammer");
            _info_array[1] = 0;
            _info_array[2] = 12;
            _info_array[3] = 30;
            _info_array[4] = 10;
            _info_array[5] = 18;
            _info_array[6] = 0.6;
            _info_array[7] = s35_wWarhammer_Equipped;
            _info_array[8] = 4;
            break;
        
        case UnknownEnum.Value_10:
            _info_array[0] = scrString("weapon_battleaxe");
            _info_array[1] = 0;
            _info_array[2] = 15;
            _info_array[3] = 50;
            _info_array[4] = 12;
            _info_array[5] = 20;
            _info_array[6] = 0.55;
            _info_array[7] = s35_wBattleAxe_Equipped;
            _info_array[8] = 264;
            break;
        
        case UnknownEnum.Value_11:
            _info_array[0] = scrString("weapon_zweihander");
            _info_array[1] = 0;
            _info_array[2] = 20;
            _info_array[3] = 40;
            _info_array[4] = 15;
            _info_array[5] = 25;
            _info_array[6] = 0.5;
            _info_array[7] = s35_wZweihander_Equipped;
            _info_array[8] = 384;
            break;
        
        case UnknownEnum.Value_12:
            _info_array[0] = scrString("weapon_starsword");
            _info_array[1] = 0;
            _info_array[2] = 10;
            _info_array[3] = 40;
            _info_array[4] = 5;
            _info_array[5] = 15;
            _info_array[6] = 0.5;
            _info_array[7] = s35_wStarSword;
            _info_array[8] = 512;
            break;
        
        case UnknownEnum.Value_13:
            _info_array[0] = scrString("weapon_starsword");
            
            if (o35_Game.starSwordKnown)
                _info_array[0] = scrString("weapon_starsword_fake");
            
            _info_array[1] = 0;
            _info_array[2] = 10;
            _info_array[3] = 5;
            _info_array[4] = 8;
            _info_array[5] = 20;
            _info_array[6] = 0.5;
            _info_array[7] = s35_wStarSword;
            _info_array[8] = 1600;
            break;
        
        case UnknownEnum.Value_14:
            _info_array[0] = scrString("armor_loincloth");
            _info_array[1] = 1;
            _info_array[2] = 0;
            _info_array[3] = 0;
            _info_array[4] = s35_aLoincloth_Equipped;
            _info_array[5] = 1;
            break;
        
        case UnknownEnum.Value_15:
            _info_array[0] = scrString("armor_clothes");
            _info_array[1] = 1;
            _info_array[2] = 2;
            _info_array[3] = 1;
            _info_array[4] = s35_aClothes_Equipped;
            _info_array[5] = 1;
            break;
        
        case UnknownEnum.Value_16:
            _info_array[0] = scrString("armor_gambeson");
            _info_array[1] = 1;
            _info_array[2] = 3;
            _info_array[3] = 1;
            _info_array[4] = s35_aGambeson_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_17:
            _info_array[0] = scrString("armor_hooded_cloak");
            _info_array[1] = 1;
            _info_array[2] = 4;
            _info_array[3] = 1;
            _info_array[4] = s35_aHood_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_18:
            _info_array[0] = scrString("armor_fungal_cloak");
            _info_array[1] = 1;
            _info_array[2] = 8;
            _info_array[3] = 2;
            _info_array[4] = s35_aGreenHood_Equipped;
            _info_array[5] = 385;
            break;
        
        case UnknownEnum.Value_19:
            _info_array[0] = scrString("armor_leather_armor");
            _info_array[1] = 1;
            _info_array[2] = 5;
            _info_array[3] = 1;
            _info_array[4] = s35_aLeather_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_20:
            _info_array[0] = scrString("armor_ring_mail");
            _info_array[1] = 1;
            _info_array[2] = 6;
            _info_array[3] = 2;
            _info_array[4] = s35_aClothes_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_21:
            _info_array[0] = scrString("armor_chain_mail");
            _info_array[1] = 1;
            _info_array[2] = 7;
            _info_array[3] = 2;
            _info_array[4] = s35_aChainmail_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_22:
            _info_array[0] = scrString("armor_lamellar_armor");
            _info_array[1] = 1;
            _info_array[2] = 7;
            _info_array[3] = 2;
            _info_array[4] = s35_aBronzePlate_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_23:
            _info_array[0] = scrString("armor_bronze_plate");
            _info_array[1] = 1;
            _info_array[2] = 10;
            _info_array[3] = 3;
            _info_array[4] = s35_aBronzePlate_Equipped;
            _info_array[5] = 8;
            break;
        
        case UnknownEnum.Value_24:
            _info_array[0] = scrString("armor_iron_plate");
            _info_array[1] = 1;
            _info_array[2] = 12;
            _info_array[3] = 3;
            _info_array[4] = s35_aIronPlate_Equipped;
            _info_array[5] = 32;
            break;
        
        case UnknownEnum.Value_25:
            _info_array[0] = scrString("armor_steel_plate");
            _info_array[1] = 1;
            _info_array[2] = 15;
            _info_array[3] = 3;
            _info_array[4] = s35_aSteelPlate_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_26:
            _info_array[0] = scrString("shield_buckler");
            _info_array[1] = 2;
            _info_array[2] = 0;
            _info_array[3] = 50;
            _info_array[4] = s35_sWoodenBuckler_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_27:
            _info_array[0] = scrString("shield_wooden");
            _info_array[1] = 2;
            _info_array[2] = 2;
            _info_array[3] = 150;
            _info_array[4] = s35_sWoodenShield_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_28:
            _info_array[0] = scrString("shield_lion");
            _info_array[1] = 2;
            _info_array[2] = 4;
            _info_array[3] = 500;
            _info_array[4] = s35_sLionShield_Equipped;
            _info_array[5] = 0;
            break;
        
        case UnknownEnum.Value_29:
            _info_array[0] = scrString("shield_dragon");
            _info_array[1] = 2;
            _info_array[2] = 8;
            _info_array[3] = 900;
            _info_array[4] = s35_sDragonShield_Equipped;
            _info_array[5] = 8;
            break;
        
        case UnknownEnum.Value_30:
            _info_array[0] = scrString("shield_phantom");
            _info_array[1] = 2;
            _info_array[2] = 8;
            _info_array[3] = 200;
            _info_array[4] = s35_sPhantomShield_Equipped;
            _info_array[5] = 80;
            break;
        
        case UnknownEnum.Value_31:
            _info_array[0] = scrString("bracers_lizard");
            _info_array[1] = 2;
            _info_array[2] = 0;
            _info_array[3] = -1;
            _info_array[4] = s35_sLizardBracers_Equipped;
            _info_array[5] = 133;
            break;
        
        case UnknownEnum.Value_32:
            _info_array[0] = scrString("bracers_naga");
            _info_array[1] = 2;
            _info_array[2] = 0;
            _info_array[3] = -1;
            _info_array[4] = s35_sNagaBracers_Equipped;
            _info_array[5] = 261;
            break;
        
        case UnknownEnum.Value_40:
            _info_array[0] = scrString("item_gem");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_39:
            _info_array[0] = scrString("item_key");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_33:
            _info_array[0] = scrString("item_potion_black");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_34:
            _info_array[0] = scrString("item_potion_blue");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_35:
            _info_array[0] = scrString("item_potion_gray");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_36:
            _info_array[0] = scrString("item_potion_green");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_37:
            _info_array[0] = scrString("item_potion_red");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_38:
            _info_array[0] = scrString("item_potion_yellow");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_41:
            _info_array[0] = scrString("item_tusk");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_42:
            _info_array[0] = scrString("item_rat_heart");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_43:
            _info_array[0] = scrString("item_bone");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_44:
            _info_array[0] = scrString("item_slime_skull");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_45:
            _info_array[0] = scrString("item_hard_skull");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_46:
            _info_array[0] = scrString("item_ball");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_47:
            _info_array[0] = scrString("item_poison_sac");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_50:
            _info_array[0] = scrString("item_insect_warp");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_51:
            _info_array[0] = scrString("item_insect_egg");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_52:
            _info_array[0] = scrString("item_combat_larva");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_53:
            _info_array[0] = scrString("item_combat_bug");
            _info_array[1] = 4;
            break;
        
        case UnknownEnum.Value_49:
            _info_array[0] = scrString("item_redcoin");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_54:
            _info_array[0] = scrString("item_ruby");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_55:
            _info_array[0] = scrString("item_emerald");
            _info_array[1] = 3;
            break;
        
        case UnknownEnum.Value_56:
            _info_array[0] = scrString("item_sapphire");
            _info_array[1] = 3;
            break;
        
        default:
            _info_array[0] = "GENERIC THING " + string(arg0);
            _info_array[1] = 3;
            break;
    }
    
    return _info_array;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16,
    Value_17,
    Value_18,
    Value_19,
    Value_20,
    Value_21,
    Value_22,
    Value_23,
    Value_24,
    Value_25,
    Value_26,
    Value_27,
    Value_28,
    Value_29,
    Value_30,
    Value_31,
    Value_32,
    Value_33,
    Value_34,
    Value_35,
    Value_36,
    Value_37,
    Value_38,
    Value_39,
    Value_40,
    Value_41,
    Value_42,
    Value_43,
    Value_44,
    Value_45,
    Value_46,
    Value_47,
    Value_49 = 49,
    Value_50,
    Value_51,
    Value_52,
    Value_53,
    Value_54,
    Value_55,
    Value_56
}
