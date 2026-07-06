// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LedgerLink {
    address public owner;
    uint256 public totalBatches;

    struct ReconciliationBatch {
        uint256 batchId;
        string systemSource;
        bytes32 dataHash;
        uint256 timestamp;
        bool IsBalanced;
    }

    mapping(uint256 => ReconciliationBatch) public batches;

    event BatchLogged(uint256 indexed batchId, string systemSource, bool IsBalanced);

    constructor() {
        owner = msg.sender;
    }

    function logBatch(string memory _source, bytes32 _dataHash, bool _balanced) public {
        require(msg.sender == owner, "Only the owner can log batches.");
        totalBatches++;
        
        batches[totalBatches] = ReconciliationBatch({
            batchId: totalBatches,
            systemSource: _source,
            dataHash: _dataHash,
            timestamp: block.timestamp,
            IsBalanced: _balanced
        });

        emit BatchLogged(totalBatches, _source, _balanced);
    }
}
pragma solidity ^0.8.13;

contract Counter {
    uint256 public number;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }
}
