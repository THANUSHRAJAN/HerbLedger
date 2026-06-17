// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Ashwagandha {

    struct Harvest {
        string batchId;
        string farmerName;
        uint latitude;
        uint longitude;
        uint harvestMonth;
        uint quantityKg;
        bool approved;
    }

    mapping(string => Harvest) public harvests;

    function addHarvest(
        string memory _batchId,
        string memory _farmerName,
        uint _latitude,
        uint _longitude,
        uint _harvestMonth,
        uint _quantityKg,
        uint _moisture,
        uint _totalAsh,
        bool _dnaMatch,
        uint _expiryMonths
    ) public {

        require(_latitude >= 8 && _latitude <= 23, "Invalid latitude");
        require(_longitude >= 68 && _longitude <= 88, "Invalid longitude");
        require(_harvestMonth >= 1 && _harvestMonth <= 5, "Invalid harvest month");
        require(_quantityKg <= 100, "Quantity exceeds limit");

        require(_moisture <= 10, "Moisture test failed");
        require(_totalAsh <= 7, "Ash test failed");
        require(_dnaMatch == true, "DNA authentication failed");

        require(_expiryMonths >= 24, "Expiry rule failed");

        harvests[_batchId] = Harvest(
            _batchId,
            _farmerName,
            _latitude,
            _longitude,
            _harvestMonth,
            _quantityKg,
            true
        );
    }
}
