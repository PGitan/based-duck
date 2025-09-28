/**
 *Submitted for verification at basescan.org on 2025-01-18
*/

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DuckLife {
    // État du canard
    bool public isBorn;
    uint public distanceTraveled;
    uint public eggCount;

    // Événements pour signaler les actions du canard
    event DuckBorn();
    event DuckMoved(uint distance);
    event EggLaid(uint totalEggs);

    // Constructeur pour initialiser les paramètres du canard
    constructor() {
        isBorn = false;
        distanceTraveled = 0;
        eggCount = 0;
    }

    // Fonction pour faire naître un canard
    function birthDuck() public {
        require(!isBorn, "Le canard est deja ne.");
        isBorn = true;
        emit DuckBorn();
    }

    // Fonction pour faire avancer le canard d'une distance aléatoire
    function moveDuck() public {
        require(isBorn, "Le canard doit etre ne avant de pouvoir bouger.");
        uint randomDistance = uint(keccak256(abi.encodePacked(block.timestamp, block.prevrandao, msg.sender))) % 10 + 1; // Distance entre 1 et 10 km
        distanceTraveled += randomDistance;
        emit DuckMoved(distanceTraveled);
    }

    // Fonction pour pondre un œuf
    function layEgg() public {
        require(isBorn, "Le canard doit etre ne avant de pouvoir pondre.");
        eggCount += 1;
        emit EggLaid(eggCount);
    }

    // Fonction pour consulter l'état actuel du canard
    function getDuckStatus() public view returns (string memory) {
        if (!isBorn) {
            return "Le canard n'est pas encore ne.";
        }
        return string(abi.encodePacked(
            "Le canard a parcouru ", uintToString(distanceTraveled), " km et a pondu ", uintToString(eggCount), " oeuf(s)."
        ));
    }

    // Fonction utilitaire pour convertir un uint en string
    function uintToString(uint v) internal pure returns (string memory) {
        if (v == 0) {
            return "0";
        }
        uint maxLen = 100;
        bytes memory reversed = new bytes(maxLen);
        uint i = 0;
        while (v != 0) {
            uint remainder = v % 10;
            v = v / 10;
            reversed[i++] = bytes1(uint8(48 + remainder));
        }
        bytes memory s = new bytes(i);
        for (uint j = 0; j < i; j++) {
            s[j] = reversed[i - 1 - j];
        }
        return string(s);
    }
}
