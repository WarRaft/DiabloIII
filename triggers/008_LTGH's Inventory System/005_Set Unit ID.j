destructable array trg__Set_Unit_ID_e1
integer trg__Set_Unit_ID_n1 = 0

function Trig_Set_Unit_ID_Gather1
    trg__Set_Unit_ID_e1[trg__Set_Unit_ID_n1] = GetEnumDestructable()
    trg__Set_Unit_ID_n1 = trg__Set_Unit_ID_n1 + 1
endfunction

//===========================================================================
// Trigger: Set Unit ID
//===========================================================================
function Trig_Set_Unit_ID_Actions
    integer l__i1
    destructable l__e1
    // Inventory 1
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0051, 1)
        SetUnitUserData(gg_unit_e001_0054, 2)
        SetUnitUserData(gg_unit_e001_0056, 3)
        SetUnitUserData(gg_unit_e001_0057, 4)
        SetUnitUserData(gg_unit_e001_0058, 5)
        SetUnitUserData(gg_unit_e001_0059, 6)
        SetUnitUserData(gg_unit_e001_0061, 7)
        SetUnitUserData(gg_unit_e001_0090, 8)
        SetUnitUserData(gg_unit_e001_0292, 9)
        SetUnitUserData(gg_unit_e001_0293, 10)
        SetUnitUserData(gg_unit_e001_0329, 11)
        SetUnitUserData(gg_unit_e001_0331, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0332, 13)
        SetUnitUserData(gg_unit_e001_0347, 14)
        SetUnitUserData(gg_unit_e001_0349, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0350, 16)
        SetUnitUserData(gg_unit_e001_0351, 17)
        SetUnitUserData(gg_unit_e001_0353, 18)
        SetUnitUserData(gg_unit_e001_0354, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID1[20] = gg_unit_e001_0385
        SetUnitUserData(gg_unit_e001_0385, 20)
        udg_Inventory_Unit_ID1[21] = gg_unit_e001_0377
        SetUnitUserData(gg_unit_e001_0377, 21)
        udg_Inventory_Unit_ID1[22] = gg_unit_e001_0362
        SetUnitUserData(gg_unit_e001_0362, 22)
        udg_Inventory_Unit_ID1[23] = gg_unit_e001_0359
        SetUnitUserData(gg_unit_e001_0359, 23)
        udg_Inventory_Unit_ID1[24] = gg_unit_e001_0355
        SetUnitUserData(gg_unit_e001_0355, 24)
        // Second Row
        udg_Inventory_Unit_ID1[25] = gg_unit_e001_0386
        SetUnitUserData(gg_unit_e001_0386, 25)
        udg_Inventory_Unit_ID1[26] = gg_unit_e001_0379
        SetUnitUserData(gg_unit_e001_0379, 26)
        udg_Inventory_Unit_ID1[27] = gg_unit_e001_0368
        SetUnitUserData(gg_unit_e001_0368, 27)
        udg_Inventory_Unit_ID1[28] = gg_unit_e001_0360
        SetUnitUserData(gg_unit_e001_0360, 28)
        udg_Inventory_Unit_ID1[29] = gg_unit_e001_0357
        SetUnitUserData(gg_unit_e001_0357, 29)
        // First Row
        udg_Inventory_Unit_ID1[30] = gg_unit_e001_0387
        SetUnitUserData(gg_unit_e001_0387, 30)
        udg_Inventory_Unit_ID1[31] = gg_unit_e001_0381
        SetUnitUserData(gg_unit_e001_0381, 31)
        udg_Inventory_Unit_ID1[32] = gg_unit_e001_0376
        SetUnitUserData(gg_unit_e001_0376, 32)
        udg_Inventory_Unit_ID1[33] = gg_unit_e001_0361
        SetUnitUserData(gg_unit_e001_0361, 33)
        udg_Inventory_Unit_ID1[34] = gg_unit_e001_0358
        SetUnitUserData(gg_unit_e001_0358, 34)
    endif
    // Inventory 2
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0418, 1)
        SetUnitUserData(gg_unit_e001_0419, 2)
        SetUnitUserData(gg_unit_e001_0420, 3)
        SetUnitUserData(gg_unit_e001_0421, 4)
        SetUnitUserData(gg_unit_e001_0422, 5)
        SetUnitUserData(gg_unit_e001_0423, 6)
        SetUnitUserData(gg_unit_e001_0424, 7)
        SetUnitUserData(gg_unit_e001_0425, 8)
        SetUnitUserData(gg_unit_e001_0426, 9)
        SetUnitUserData(gg_unit_e001_0427, 10)
        SetUnitUserData(gg_unit_e001_0428, 11)
        SetUnitUserData(gg_unit_e001_0429, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0430, 13)
        SetUnitUserData(gg_unit_e001_0431, 14)
        SetUnitUserData(gg_unit_e001_0432, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0433, 16)
        SetUnitUserData(gg_unit_e001_0434, 17)
        SetUnitUserData(gg_unit_e001_0435, 18)
        SetUnitUserData(gg_unit_e001_0436, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID2[20] = gg_unit_e001_0449
        SetUnitUserData(gg_unit_e001_0449, 20)
        udg_Inventory_Unit_ID2[21] = gg_unit_e001_0446
        SetUnitUserData(gg_unit_e001_0446, 21)
        udg_Inventory_Unit_ID2[22] = gg_unit_e001_0443
        SetUnitUserData(gg_unit_e001_0443, 22)
        udg_Inventory_Unit_ID2[23] = gg_unit_e001_0440
        SetUnitUserData(gg_unit_e001_0440, 23)
        udg_Inventory_Unit_ID2[24] = gg_unit_e001_0437
        SetUnitUserData(gg_unit_e001_0437, 24)
        // Second Row
        udg_Inventory_Unit_ID2[25] = gg_unit_e001_0450
        SetUnitUserData(gg_unit_e001_0450, 25)
        udg_Inventory_Unit_ID2[26] = gg_unit_e001_0447
        SetUnitUserData(gg_unit_e001_0447, 26)
        udg_Inventory_Unit_ID2[27] = gg_unit_e001_0444
        SetUnitUserData(gg_unit_e001_0444, 27)
        udg_Inventory_Unit_ID2[28] = gg_unit_e001_0441
        SetUnitUserData(gg_unit_e001_0441, 28)
        udg_Inventory_Unit_ID2[29] = gg_unit_e001_0438
        SetUnitUserData(gg_unit_e001_0439, 29)
        // First Row
        udg_Inventory_Unit_ID2[30] = gg_unit_e001_0451
        SetUnitUserData(gg_unit_e001_0451, 30)
        udg_Inventory_Unit_ID2[31] = gg_unit_e001_0448
        SetUnitUserData(gg_unit_e001_0448, 31)
        udg_Inventory_Unit_ID2[32] = gg_unit_e001_0445
        SetUnitUserData(gg_unit_e001_0445, 32)
        udg_Inventory_Unit_ID2[33] = gg_unit_e001_0442
        SetUnitUserData(gg_unit_e001_0442, 33)
        udg_Inventory_Unit_ID2[34] = gg_unit_e001_0439
        SetUnitUserData(gg_unit_e001_0439, 34)
    endif
    // Inventory 3
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0453, 1)
        SetUnitUserData(gg_unit_e001_0454, 2)
        SetUnitUserData(gg_unit_e001_0455, 3)
        SetUnitUserData(gg_unit_e001_0456, 4)
        SetUnitUserData(gg_unit_e001_0457, 5)
        SetUnitUserData(gg_unit_e001_0458, 6)
        SetUnitUserData(gg_unit_e001_0459, 7)
        SetUnitUserData(gg_unit_e001_0460, 8)
        SetUnitUserData(gg_unit_e001_0461, 9)
        SetUnitUserData(gg_unit_e001_0462, 10)
        SetUnitUserData(gg_unit_e001_0463, 11)
        SetUnitUserData(gg_unit_e001_0464, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0465, 13)
        SetUnitUserData(gg_unit_e001_0466, 14)
        SetUnitUserData(gg_unit_e001_0467, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0468, 16)
        SetUnitUserData(gg_unit_e001_0469, 17)
        SetUnitUserData(gg_unit_e001_0470, 18)
        SetUnitUserData(gg_unit_e001_0471, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID3[20] = gg_unit_e001_0484
        SetUnitUserData(gg_unit_e001_0484, 20)
        udg_Inventory_Unit_ID3[21] = gg_unit_e001_0481
        SetUnitUserData(gg_unit_e001_0481, 21)
        udg_Inventory_Unit_ID3[22] = gg_unit_e001_0478
        SetUnitUserData(gg_unit_e001_0478, 22)
        udg_Inventory_Unit_ID3[23] = gg_unit_e001_0475
        SetUnitUserData(gg_unit_e001_0475, 23)
        udg_Inventory_Unit_ID3[24] = gg_unit_e001_0472
        SetUnitUserData(gg_unit_e001_0472, 24)
        // Second Row
        udg_Inventory_Unit_ID3[25] = gg_unit_e001_0485
        SetUnitUserData(gg_unit_e001_0485, 25)
        udg_Inventory_Unit_ID3[26] = gg_unit_e001_0482
        SetUnitUserData(gg_unit_e001_0482, 26)
        udg_Inventory_Unit_ID3[27] = gg_unit_e001_0479
        SetUnitUserData(gg_unit_e001_0479, 27)
        udg_Inventory_Unit_ID3[28] = gg_unit_e001_0476
        SetUnitUserData(gg_unit_e001_0476, 28)
        udg_Inventory_Unit_ID3[29] = gg_unit_e001_0473
        SetUnitUserData(gg_unit_e001_0473, 29)
        // First Row
        udg_Inventory_Unit_ID3[30] = gg_unit_e001_0486
        SetUnitUserData(gg_unit_e001_0486, 30)
        udg_Inventory_Unit_ID3[31] = gg_unit_e001_0483
        SetUnitUserData(gg_unit_e001_0483, 31)
        udg_Inventory_Unit_ID3[32] = gg_unit_e001_0480
        SetUnitUserData(gg_unit_e001_0480, 32)
        udg_Inventory_Unit_ID3[33] = gg_unit_e001_0477
        SetUnitUserData(gg_unit_e001_0477, 33)
        udg_Inventory_Unit_ID3[34] = gg_unit_e001_0474
        SetUnitUserData(gg_unit_e001_0474, 34)
    endif
    // Inventory 4
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0489, 1)
        SetUnitUserData(gg_unit_e001_0490, 2)
        SetUnitUserData(gg_unit_e001_0491, 3)
        SetUnitUserData(gg_unit_e001_0492, 4)
        SetUnitUserData(gg_unit_e001_0493, 5)
        SetUnitUserData(gg_unit_e001_0494, 6)
        SetUnitUserData(gg_unit_e001_0495, 7)
        SetUnitUserData(gg_unit_e001_0496, 8)
        SetUnitUserData(gg_unit_e001_0497, 9)
        SetUnitUserData(gg_unit_e001_0498, 10)
        SetUnitUserData(gg_unit_e001_0499, 11)
        SetUnitUserData(gg_unit_e001_0500, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0501, 13)
        SetUnitUserData(gg_unit_e001_0502, 14)
        SetUnitUserData(gg_unit_e001_0503, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0504, 16)
        SetUnitUserData(gg_unit_e001_0505, 17)
        SetUnitUserData(gg_unit_e001_0506, 18)
        SetUnitUserData(gg_unit_e001_0507, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID4[20] = gg_unit_e001_0520
        SetUnitUserData(gg_unit_e001_0520, 20)
        udg_Inventory_Unit_ID4[21] = gg_unit_e001_0517
        SetUnitUserData(gg_unit_e001_0517, 21)
        udg_Inventory_Unit_ID4[22] = gg_unit_e001_0514
        SetUnitUserData(gg_unit_e001_0514, 22)
        udg_Inventory_Unit_ID4[23] = gg_unit_e001_0511
        SetUnitUserData(gg_unit_e001_0511, 23)
        udg_Inventory_Unit_ID4[24] = gg_unit_e001_0508
        SetUnitUserData(gg_unit_e001_0508, 24)
        // Second Row
        udg_Inventory_Unit_ID4[25] = gg_unit_e001_0521
        SetUnitUserData(gg_unit_e001_0521, 25)
        udg_Inventory_Unit_ID4[26] = gg_unit_e001_0518
        SetUnitUserData(gg_unit_e001_0518, 26)
        udg_Inventory_Unit_ID4[27] = gg_unit_e001_0515
        SetUnitUserData(gg_unit_e001_0515, 27)
        udg_Inventory_Unit_ID4[28] = gg_unit_e001_0512
        SetUnitUserData(gg_unit_e001_0512, 28)
        udg_Inventory_Unit_ID4[29] = gg_unit_e001_0509
        SetUnitUserData(gg_unit_e001_0509, 29)
        // First Row
        udg_Inventory_Unit_ID4[30] = gg_unit_e001_0522
        SetUnitUserData(gg_unit_e001_0522, 30)
        udg_Inventory_Unit_ID4[31] = gg_unit_e001_0519
        SetUnitUserData(gg_unit_e001_0519, 31)
        udg_Inventory_Unit_ID4[32] = gg_unit_e001_0516
        SetUnitUserData(gg_unit_e001_0516, 32)
        udg_Inventory_Unit_ID4[33] = gg_unit_e001_0513
        SetUnitUserData(gg_unit_e001_0513, 33)
        udg_Inventory_Unit_ID4[34] = gg_unit_e001_0510
        SetUnitUserData(gg_unit_e001_0510, 34)
    endif
    // Inventory 5
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0525, 1)
        SetUnitUserData(gg_unit_e001_0526, 2)
        SetUnitUserData(gg_unit_e001_0527, 3)
        SetUnitUserData(gg_unit_e001_0528, 4)
        SetUnitUserData(gg_unit_e001_0529, 5)
        SetUnitUserData(gg_unit_e001_0530, 6)
        SetUnitUserData(gg_unit_e001_0531, 7)
        SetUnitUserData(gg_unit_e001_0532, 8)
        SetUnitUserData(gg_unit_e001_0533, 9)
        SetUnitUserData(gg_unit_e001_0534, 10)
        SetUnitUserData(gg_unit_e001_0535, 11)
        SetUnitUserData(gg_unit_e001_0536, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0537, 13)
        SetUnitUserData(gg_unit_e001_0538, 14)
        SetUnitUserData(gg_unit_e001_0539, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0540, 16)
        SetUnitUserData(gg_unit_e001_0541, 17)
        SetUnitUserData(gg_unit_e001_0542, 18)
        SetUnitUserData(gg_unit_e001_0543, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID5[20] = gg_unit_e001_0556
        SetUnitUserData(gg_unit_e001_0556, 20)
        udg_Inventory_Unit_ID5[21] = gg_unit_e001_0553
        SetUnitUserData(gg_unit_e001_0553, 21)
        udg_Inventory_Unit_ID5[22] = gg_unit_e001_0550
        SetUnitUserData(gg_unit_e001_0550, 22)
        udg_Inventory_Unit_ID5[23] = gg_unit_e001_0547
        SetUnitUserData(gg_unit_e001_0547, 23)
        udg_Inventory_Unit_ID5[24] = gg_unit_e001_0544
        SetUnitUserData(gg_unit_e001_0544, 24)
        // Second Row
        udg_Inventory_Unit_ID5[25] = gg_unit_e001_0557
        SetUnitUserData(gg_unit_e001_0557, 25)
        udg_Inventory_Unit_ID5[26] = gg_unit_e001_0554
        SetUnitUserData(gg_unit_e001_0554, 26)
        udg_Inventory_Unit_ID5[27] = gg_unit_e001_0551
        SetUnitUserData(gg_unit_e001_0551, 27)
        udg_Inventory_Unit_ID5[28] = gg_unit_e001_0548
        SetUnitUserData(gg_unit_e001_0548, 28)
        udg_Inventory_Unit_ID5[29] = gg_unit_e001_0545
        SetUnitUserData(gg_unit_e001_0545, 29)
        // First Row
        udg_Inventory_Unit_ID5[30] = gg_unit_e001_0558
        SetUnitUserData(gg_unit_e001_0558, 30)
        udg_Inventory_Unit_ID5[31] = gg_unit_e001_0555
        SetUnitUserData(gg_unit_e001_0555, 31)
        udg_Inventory_Unit_ID5[32] = gg_unit_e001_0552
        SetUnitUserData(gg_unit_e001_0552, 32)
        udg_Inventory_Unit_ID5[33] = gg_unit_e001_0549
        SetUnitUserData(gg_unit_e001_0549, 33)
        udg_Inventory_Unit_ID5[34] = gg_unit_e001_0546
        SetUnitUserData(gg_unit_e001_0546, 34)
    endif
    // Inventory 6
    if true then
        // Equippable Slots
        SetUnitUserData(gg_unit_e001_0561, 1)
        SetUnitUserData(gg_unit_e001_0562, 2)
        SetUnitUserData(gg_unit_e001_0563, 3)
        SetUnitUserData(gg_unit_e001_0564, 4)
        SetUnitUserData(gg_unit_e001_0565, 5)
        SetUnitUserData(gg_unit_e001_0566, 6)
        SetUnitUserData(gg_unit_e001_0567, 7)
        SetUnitUserData(gg_unit_e001_0568, 8)
        SetUnitUserData(gg_unit_e001_0569, 9)
        SetUnitUserData(gg_unit_e001_0570, 10)
        SetUnitUserData(gg_unit_e001_0571, 11)
        SetUnitUserData(gg_unit_e001_0572, 12)
        // Ress
        SetUnitUserData(gg_unit_e001_0573, 13)
        SetUnitUserData(gg_unit_e001_0574, 14)
        SetUnitUserData(gg_unit_e001_0575, 15)
        // Potions
        SetUnitUserData(gg_unit_e001_0576, 16)
        SetUnitUserData(gg_unit_e001_0577, 17)
        SetUnitUserData(gg_unit_e001_0578, 18)
        SetUnitUserData(gg_unit_e001_0579, 19)
        // Inventory Slots
        // First Row
        udg_Inventory_Unit_ID6[20] = gg_unit_e001_0592
        SetUnitUserData(gg_unit_e001_0592, 20)
        udg_Inventory_Unit_ID6[21] = gg_unit_e001_0589
        SetUnitUserData(gg_unit_e001_0589, 21)
        udg_Inventory_Unit_ID6[22] = gg_unit_e001_0586
        SetUnitUserData(gg_unit_e001_0586, 22)
        udg_Inventory_Unit_ID6[23] = gg_unit_e001_0583
        SetUnitUserData(gg_unit_e001_0583, 23)
        udg_Inventory_Unit_ID6[24] = gg_unit_e001_0580
        SetUnitUserData(gg_unit_e001_0580, 24)
        // Second Row
        udg_Inventory_Unit_ID6[25] = gg_unit_e001_0593
        SetUnitUserData(gg_unit_e001_0593, 25)
        udg_Inventory_Unit_ID6[26] = gg_unit_e001_0590
        SetUnitUserData(gg_unit_e001_0590, 26)
        udg_Inventory_Unit_ID6[27] = gg_unit_e001_0587
        SetUnitUserData(gg_unit_e001_0587, 27)
        udg_Inventory_Unit_ID6[28] = gg_unit_e001_0584
        SetUnitUserData(gg_unit_e001_0584, 28)
        udg_Inventory_Unit_ID6[29] = gg_unit_e001_0581
        SetUnitUserData(gg_unit_e001_0581, 29)
        // First Row
        udg_Inventory_Unit_ID6[30] = gg_unit_e001_0594
        SetUnitUserData(gg_unit_e001_0594, 30)
        udg_Inventory_Unit_ID6[31] = gg_unit_e001_0591
        SetUnitUserData(gg_unit_e001_0591, 31)
        udg_Inventory_Unit_ID6[32] = gg_unit_e001_0588
        SetUnitUserData(gg_unit_e001_0588, 32)
        udg_Inventory_Unit_ID6[33] = gg_unit_e001_0585
        SetUnitUserData(gg_unit_e001_0585, 33)
        udg_Inventory_Unit_ID6[34] = gg_unit_e001_0582
        SetUnitUserData(gg_unit_e001_0582, 34)
    endif
    // Hides inventory
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 6
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        trg__Set_Unit_ID_n1 = 0
        EnumDestructablesInRect(udg_Inventory_Visibility_Over_Invt[bj_forLoopAIndex], null, function Trig_Set_Unit_ID_Gather1)
        l__i1 = 0
        loop
            exitwhen l__i1 >= trg__Set_Unit_ID_n1
            l__e1 = trg__Set_Unit_ID_e1[l__i1]
            ShowDestructable(l__e1, false)
            l__i1 = l__i1 + 1
        endloop
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

//===========================================================================
trigger gg_trg_Set_Unit_ID = CreateTrigger()

function InitTrig_Set_Unit_ID
    TriggerRegisterTimerEvent(gg_trg_Set_Unit_ID, 1.00, false)
    TriggerAddAction(gg_trg_Set_Unit_ID, function Trig_Set_Unit_ID_Actions)
endfunction
