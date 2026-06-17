// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Amla {

    struct Harvest {
        string batchId;
        bool approved;
    }

    mapping(string => Harvest) public harvests;

    function addHarvest(
        string memory _batchId,
        uint _latitude,
        uint _longitude,
        uint _month,
        uint _quantity,
        uint _moisture,
        uint _vitaminC,
        bool _fungalTest,
        uint _totalAsh,
        uint _expiryMonths
    ) public {

        require(_latitude >= 20 && _latitude <= 27, "Latitude invalid");
        require(_longitude >= 75 && _longitude <= 85, "Longitude invalid");
        require(_month >= 2 && _month <= 5, "Month invalid");
        require(_quantity <= 90, "Quantity exceeded");

        require(_moisture <= 12, "Moisture failed");
        require(_vitaminC >= 300, "Vitamin C failed");
        require(_fungalTest == false, "Fungal detected");
        require(_totalAsh <= 5, "Ash failed");

        require(_expiryMonths <= 24, "Expiry invalid");

        harvests[_batchId] = Harvest(_batchId, true);
    }
}
