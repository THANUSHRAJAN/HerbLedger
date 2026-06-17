// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Yashtimadhu {

    struct Harvest {
        string batchId;
        uint latitude;
        uint longitude;
        uint month;
        uint quantityKg;
        bool approved;
    }

    mapping(string => Harvest) public harvests;

    function addHarvest(
        string memory _batchId,
        uint _latitude,
        uint _longitude,
        uint _month,
        uint _quantityKg,
        uint _moisture,
        uint _glycyrrhizin,
        uint _foreignMatter,
        uint _expiryMonths
    ) public {

        require(_latitude >= 20 && _latitude <= 30, "Latitude invalid");
        require(_longitude >= 70 && _longitude <= 80, "Longitude invalid");
        require(_month >= 10 && _month <= 12, "Invalid harvest month");
        require(_quantityKg <= 60, "Quantity exceeded");

        require(_moisture <= 9, "Moisture failed");
        require(_glycyrrhizin >= 25, "Glycyrrhizin too low");
        require(_foreignMatter <= 2, "Foreign matter failed");

        require(_expiryMonths == 24, "Expiry invalid");

        harvests[_batchId] = Harvest(
            _batchId,
            _latitude,
            _longitude,
            _month,
            _quantityKg,
            true
        );
    }
}
