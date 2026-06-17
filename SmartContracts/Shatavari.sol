// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Shatavari {

    struct Harvest {
        string batchId;
        uint quantity;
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
        uint _totalAsh,
        uint _saponin,
        uint _expiryMonths
    ) public {

        require(_latitude >= 12 && _latitude <= 18, "Latitude invalid");
        require(_longitude >= 74 && _longitude <= 80, "Longitude invalid");
        require(_month >= 1 && _month <= 5, "Month invalid");
        require(_quantity <= 70, "Quantity exceeded");

        require(_moisture <= 9, "Moisture failed");
        require(_totalAsh <= 6, "Ash failed");
        require(_saponin >= 5, "Saponin too low");

        require(_expiryMonths >= 24, "Expiry failed");

        harvests[_batchId] = Harvest(_batchId, _quantity, true);
    }
}
