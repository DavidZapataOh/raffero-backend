// SPDX-License-Identifier: GPL-3.0
/*
    Copyright 2021 0KIMS association.

    This file is generated with [snarkJS](https://github.com/iden3/snarkjs).

    snarkJS is a free software: you can redistribute it and/or modify it
    under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    snarkJS is distributed in the hope that it will be useful, but WITHOUT
    ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
    or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public
    License for more details.

    You should have received a copy of the GNU General Public License
    along with snarkJS. If not, see <https://www.gnu.org/licenses/>.
*/

pragma solidity >=0.7.0 <0.9.0;

contract Groth16Verifier {
    // Scalar field size
    uint256 constant r    = 21888242871839275222246405745257275088548364400416034343698204186575808495617;
    // Base field size
    uint256 constant q   = 21888242871839275222246405745257275088696311157297823662689037894645226208583;

    // Verification Key data
    uint256 constant alphax  = 3772630361338520080912887137954765126663890940913942673121937169200138736377;
    uint256 constant alphay  = 2668491215068096958959675058898689821135939949255351227432296506437799204671;
    uint256 constant betax1  = 5476296285374998243943270606317584359685134979905166739771988744170543953061;
    uint256 constant betax2  = 4413953536567634661902285627102506649660483907088246547577102088275061900364;
    uint256 constant betay1  = 7325851382282615468506633218876423973220489424934920127573670267165755086677;
    uint256 constant betay2  = 18718166618233029041488525298906380598006368363708077536098705635900824997842;
    uint256 constant gammax1 = 11559732032986387107991004021392285783925812861821192530917403151452391805634;
    uint256 constant gammax2 = 10857046999023057135944570762232829481370756359578518086990519993285655852781;
    uint256 constant gammay1 = 4082367875863433681332203403145435568316851327593401208105741076214120093531;
    uint256 constant gammay2 = 8495653923123431417604973247489272438418190587263600148770280649306958101930;
    uint256 constant deltax1 = 1261744776983070198881346772673615987272900653683575984222915475822579186362;
    uint256 constant deltax2 = 4382907911651000692600341445379215370981719507657487495888252038080941803062;
    uint256 constant deltay1 = 12954935737366397236211094436831376444785598897205640316858967186105418786825;
    uint256 constant deltay2 = 20357166723917545599657106947190189423777906462727160001056379453060637812161;

    
    uint256 constant IC0x = 20448364202445010783464983795509224470400050103247250859710588554955492217350;
    uint256 constant IC0y = 18628585546325190109017652767276337153199394797501248600590232695229338348054;
    
    uint256 constant IC1x = 20106936978329743756217095274396831239628465296904605050663029046833884374688;
    uint256 constant IC1y = 13847079930585506669930599205682165237867930544488352877036037729373819277328;
    
    uint256 constant IC2x = 19173830209689137031407536027415298782829213686471508907796886542976001998712;
    uint256 constant IC2y = 611972505829675220192585360225582666248804525099619875095832825000055127148;
    
    uint256 constant IC3x = 14325341736159977839863952786428337370719017299208586143131401630142368233130;
    uint256 constant IC3y = 374782374284844728600072633144200724710166909905324693509097265607307479398;
    
    uint256 constant IC4x = 6977451578964743300923510874150975191645885683728776948939563581785229814941;
    uint256 constant IC4y = 10661376236690685174918074821955868932946090143637719193241437251553531580918;
    
    uint256 constant IC5x = 8866754662770101381730745126219768380573631257940579510133912700085501597688;
    uint256 constant IC5y = 9083845513372411582865389215969180465412503720944452631300103014606208820490;
    
    uint256 constant IC6x = 6931810453552742972802126877848142932811304986987802043938401176022959618272;
    uint256 constant IC6y = 19198126067125561967604145964709522561991376173735001836096124621496633315560;
    
    uint256 constant IC7x = 3093327185940996842566520186514878851939468735820812715502052460594903372483;
    uint256 constant IC7y = 10308792142491752265555765238024126995553981111048616799814512318287059517370;
    
    uint256 constant IC8x = 11944108553527692926249154216638520162930430324260596267202208195465562758442;
    uint256 constant IC8y = 15852752578337077633323049201588357660824346392798490187713657700804748131165;
    
    uint256 constant IC9x = 18971181622671590630330866302891357514626767880896022951261264442821359428650;
    uint256 constant IC9y = 9246335442825690270440364487868784051255223280995868414982190151178623029251;
    
    uint256 constant IC10x = 15376815314569965120838418393644696890816547203369388546745579777857468492655;
    uint256 constant IC10y = 16513207987474684662379129281265728628151901683171910041609869368789171137810;
    
    uint256 constant IC11x = 17927846576157836902358365315797175760562266634351539518068176309795634650414;
    uint256 constant IC11y = 6756046279032361311116257667560119826889282212458512694645312954787583033016;
    
    uint256 constant IC12x = 19785959521954212500117908499943552336408065681256195000402359511849924934982;
    uint256 constant IC12y = 12553042727161631468592058205489094885658160513758852456718879812738421921260;
    
    uint256 constant IC13x = 6714971566146797851370869356130376188423118781481123016212657240136510052879;
    uint256 constant IC13y = 7402790899419853108801152143897758363497904707497044116343919976783839324561;
    
    uint256 constant IC14x = 1918235362725759658414935594625811938097727605054684257816747901281992790645;
    uint256 constant IC14y = 18433556559035398781933080231849554378415101575871276330511986810598255365340;
    
    uint256 constant IC15x = 5872903414484255907415510858316362306983091143094622757702026319702681874057;
    uint256 constant IC15y = 12974225298212689188349024833326170446455689179696938948679909242695620559789;
    
    uint256 constant IC16x = 10561802796468939647581104235932086629386266103161158344101387799113956421450;
    uint256 constant IC16y = 14153378083866311617397202376506893071799052158269241892300320768741432456937;
    
    uint256 constant IC17x = 13439253142302595848135303307214350844773715173891986116910220110192664807361;
    uint256 constant IC17y = 1045774092838235316130642310794520183287438183465588170452464237920438086726;
    
    uint256 constant IC18x = 5819715594608755064415553911770872784086067490039284475072359089226975322400;
    uint256 constant IC18y = 1254176681679932345378822227409427473955041374874898891623230050015726527392;
    
    uint256 constant IC19x = 19495474643571260974625613066410225788727202927843594738782914352205392368072;
    uint256 constant IC19y = 19896837262531841310600403708093611983177041069169070500640644241199074700706;
    
    uint256 constant IC20x = 3461233762162167009085206421312601421022897694719919991578684931623347172289;
    uint256 constant IC20y = 12241205988179812318774337170768571354110843493570231940086204250180298397154;
    
    uint256 constant IC21x = 4638842612183868036631246956327655680306681841580994258411509096095990142291;
    uint256 constant IC21y = 16962806903412835809128545631636598403341688673017896227778120330550994731346;
    
    uint256 constant IC22x = 13991338870421374864084053392753441291999450043710648742871702865676400220501;
    uint256 constant IC22y = 15970194408493180888213084230464727177636452491836131265882757238102590690630;
    
    uint256 constant IC23x = 16372155252304716071825049608498003612303048072846509133875162887214709001213;
    uint256 constant IC23y = 14615916029874510763952072293361280281825770604809337397559612341355533390804;
    
    uint256 constant IC24x = 5891965757274159326421665124259428775203867544113001324394440435199302954004;
    uint256 constant IC24y = 10880475162978271922934546628555012718074257407326612773427751601103928754616;
    
 
    // Memory data
    uint16 constant pVk = 0;
    uint16 constant pPairing = 128;

    uint16 constant pLastMem = 896;

    function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[24] calldata _pubSignals) public view returns (bool) {
        assembly {
            function checkField(v) {
                if iszero(lt(v, r)) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }
            
            // G1 function to multiply a G1 value(x,y) to value in an address
            function g1_mulAccC(pR, x, y, s) {
                let success
                let mIn := mload(0x40)
                mstore(mIn, x)
                mstore(add(mIn, 32), y)
                mstore(add(mIn, 64), s)

                success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }

                mstore(add(mIn, 64), mload(pR))
                mstore(add(mIn, 96), mload(add(pR, 32)))

                success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }

            function checkPairing(pA, pB, pC, pubSignals, pMem) -> isOk {
                let _pPairing := add(pMem, pPairing)
                let _pVk := add(pMem, pVk)

                mstore(_pVk, IC0x)
                mstore(add(_pVk, 32), IC0y)

                // Compute the linear combination vk_x
                
                g1_mulAccC(_pVk, IC1x, IC1y, calldataload(add(pubSignals, 0)))
                
                g1_mulAccC(_pVk, IC2x, IC2y, calldataload(add(pubSignals, 32)))
                
                g1_mulAccC(_pVk, IC3x, IC3y, calldataload(add(pubSignals, 64)))
                
                g1_mulAccC(_pVk, IC4x, IC4y, calldataload(add(pubSignals, 96)))
                
                g1_mulAccC(_pVk, IC5x, IC5y, calldataload(add(pubSignals, 128)))
                
                g1_mulAccC(_pVk, IC6x, IC6y, calldataload(add(pubSignals, 160)))
                
                g1_mulAccC(_pVk, IC7x, IC7y, calldataload(add(pubSignals, 192)))
                
                g1_mulAccC(_pVk, IC8x, IC8y, calldataload(add(pubSignals, 224)))
                
                g1_mulAccC(_pVk, IC9x, IC9y, calldataload(add(pubSignals, 256)))
                
                g1_mulAccC(_pVk, IC10x, IC10y, calldataload(add(pubSignals, 288)))
                
                g1_mulAccC(_pVk, IC11x, IC11y, calldataload(add(pubSignals, 320)))
                
                g1_mulAccC(_pVk, IC12x, IC12y, calldataload(add(pubSignals, 352)))
                
                g1_mulAccC(_pVk, IC13x, IC13y, calldataload(add(pubSignals, 384)))
                
                g1_mulAccC(_pVk, IC14x, IC14y, calldataload(add(pubSignals, 416)))
                
                g1_mulAccC(_pVk, IC15x, IC15y, calldataload(add(pubSignals, 448)))
                
                g1_mulAccC(_pVk, IC16x, IC16y, calldataload(add(pubSignals, 480)))
                
                g1_mulAccC(_pVk, IC17x, IC17y, calldataload(add(pubSignals, 512)))
                
                g1_mulAccC(_pVk, IC18x, IC18y, calldataload(add(pubSignals, 544)))
                
                g1_mulAccC(_pVk, IC19x, IC19y, calldataload(add(pubSignals, 576)))
                
                g1_mulAccC(_pVk, IC20x, IC20y, calldataload(add(pubSignals, 608)))
                
                g1_mulAccC(_pVk, IC21x, IC21y, calldataload(add(pubSignals, 640)))
                
                g1_mulAccC(_pVk, IC22x, IC22y, calldataload(add(pubSignals, 672)))
                
                g1_mulAccC(_pVk, IC23x, IC23y, calldataload(add(pubSignals, 704)))
                
                g1_mulAccC(_pVk, IC24x, IC24y, calldataload(add(pubSignals, 736)))
                

                // -A
                mstore(_pPairing, calldataload(pA))
                mstore(add(_pPairing, 32), mod(sub(q, calldataload(add(pA, 32))), q))

                // B
                mstore(add(_pPairing, 64), calldataload(pB))
                mstore(add(_pPairing, 96), calldataload(add(pB, 32)))
                mstore(add(_pPairing, 128), calldataload(add(pB, 64)))
                mstore(add(_pPairing, 160), calldataload(add(pB, 96)))

                // alpha1
                mstore(add(_pPairing, 192), alphax)
                mstore(add(_pPairing, 224), alphay)

                // beta2
                mstore(add(_pPairing, 256), betax1)
                mstore(add(_pPairing, 288), betax2)
                mstore(add(_pPairing, 320), betay1)
                mstore(add(_pPairing, 352), betay2)

                // vk_x
                mstore(add(_pPairing, 384), mload(add(pMem, pVk)))
                mstore(add(_pPairing, 416), mload(add(pMem, add(pVk, 32))))


                // gamma2
                mstore(add(_pPairing, 448), gammax1)
                mstore(add(_pPairing, 480), gammax2)
                mstore(add(_pPairing, 512), gammay1)
                mstore(add(_pPairing, 544), gammay2)

                // C
                mstore(add(_pPairing, 576), calldataload(pC))
                mstore(add(_pPairing, 608), calldataload(add(pC, 32)))

                // delta2
                mstore(add(_pPairing, 640), deltax1)
                mstore(add(_pPairing, 672), deltax2)
                mstore(add(_pPairing, 704), deltay1)
                mstore(add(_pPairing, 736), deltay2)


                let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)

                isOk := and(success, mload(_pPairing))
            }

            let pMem := mload(0x40)
            mstore(0x40, add(pMem, pLastMem))

            // Validate that all evaluations ∈ F
            
            checkField(calldataload(add(_pubSignals, 0)))
            
            checkField(calldataload(add(_pubSignals, 32)))
            
            checkField(calldataload(add(_pubSignals, 64)))
            
            checkField(calldataload(add(_pubSignals, 96)))
            
            checkField(calldataload(add(_pubSignals, 128)))
            
            checkField(calldataload(add(_pubSignals, 160)))
            
            checkField(calldataload(add(_pubSignals, 192)))
            
            checkField(calldataload(add(_pubSignals, 224)))
            
            checkField(calldataload(add(_pubSignals, 256)))
            
            checkField(calldataload(add(_pubSignals, 288)))
            
            checkField(calldataload(add(_pubSignals, 320)))
            
            checkField(calldataload(add(_pubSignals, 352)))
            
            checkField(calldataload(add(_pubSignals, 384)))
            
            checkField(calldataload(add(_pubSignals, 416)))
            
            checkField(calldataload(add(_pubSignals, 448)))
            
            checkField(calldataload(add(_pubSignals, 480)))
            
            checkField(calldataload(add(_pubSignals, 512)))
            
            checkField(calldataload(add(_pubSignals, 544)))
            
            checkField(calldataload(add(_pubSignals, 576)))
            
            checkField(calldataload(add(_pubSignals, 608)))
            
            checkField(calldataload(add(_pubSignals, 640)))
            
            checkField(calldataload(add(_pubSignals, 672)))
            
            checkField(calldataload(add(_pubSignals, 704)))
            
            checkField(calldataload(add(_pubSignals, 736)))
            

            // Validate all evaluations
            let isValid := checkPairing(_pA, _pB, _pC, _pubSignals, pMem)

            mstore(0, isValid)
             return(0, 0x20)
         }
     }
 }
