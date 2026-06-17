// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Giloy {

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
        bool _alkaloid,
        uint _foreignMatter,
        uint _expiryMonths
    ) public {

        require(_latitude >= 18 && _latitude <= 25, "Latitude invalid");
        require(_longitude >= 75 && _longitude <= 82, "Longitude invalid");
        require(_month >= 1 && _month <= 5, "Month invalid");
        require(_quantity <= 60, "Quantity exceeded");

        require(_moisture <= 11, "Moisture failed");
        require(_alkaloid == true, "Alkaloid test failed");
        require(_foreignMatter <= 2, "Foreign matter failed");

        require(_expiryMonths >= 24, "Expiry invalid");

        harvests[_batchId] = Harvest(_batchId, true);
    }
}
