// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SupplyChain {
    struct ProduceBatch {
        uint256 id;
        address farmer;
        string produceType;
        uint256 quantity;
        uint256 harvestDate;
        address currentOwner;
        string qualityRating;
        uint256[] priceHistory;
        address[] ownershipHistory;
        bool isActive;
    }
    
    mapping(uint256 => ProduceBatch) public batches;
    uint256 public nextBatchId = 1;
    
    event BatchCreated(uint256 indexed batchId, address indexed farmer, string produceType);
    event OwnershipTransferred(uint256 indexed batchId, address indexed from, address indexed to);
    event QualityUpdated(uint256 indexed batchId, string qualityRating);
    event PriceUpdated(uint256 indexed batchId, uint256 price);
    
    modifier onlyOwner(uint256 batchId) {
        require(batches[batchId].currentOwner == msg.sender, "Not the owner of this batch");
        _;
    }
    
    modifier batchExists(uint256 batchId) {
        require(batches[batchId].isActive, "Batch does not exist");
        _;
    }
    
    function createBatch(
        string memory _produceType,
        uint256 _quantity,
        uint256 _harvestDate
    ) public returns (uint256) {
        uint256 batchId = nextBatchId++;
        
        ProduceBatch storage newBatch = batches[batchId];
        newBatch.id = batchId;
        newBatch.farmer = msg.sender;
        newBatch.produceType = _produceType;
        newBatch.quantity = _quantity;
        newBatch.harvestDate = _harvestDate;
        newBatch.currentOwner = msg.sender;
        newBatch.qualityRating = "";
        newBatch.ownershipHistory.push(msg.sender);
        newBatch.isActive = true;
        
        emit BatchCreated(batchId, msg.sender, _produceType);
        return batchId;
    }
    
    function transferOwnership(uint256 batchId, address newOwner) 
        public 
        onlyOwner(batchId) 
        batchExists(batchId) 
    {
        require(newOwner != address(0), "Invalid new owner address");
        
        address previousOwner = batches[batchId].currentOwner;
        batches[batchId].currentOwner = newOwner;
        batches[batchId].ownershipHistory.push(newOwner);
        
        emit OwnershipTransferred(batchId, previousOwner, newOwner);
    }
    
    function updateQuality(uint256 batchId, string memory _qualityRating) 
        public 
        onlyOwner(batchId) 
        batchExists(batchId) 
    {
        batches[batchId].qualityRating = _qualityRating;
        emit QualityUpdated(batchId, _qualityRating);
    }
    
    function updatePrice(uint256 batchId, uint256 price) 
        public 
        onlyOwner(batchId) 
        batchExists(batchId) 
    {
        batches[batchId].priceHistory.push(price);
        emit PriceUpdated(batchId, price);
    }
    
    function getBatch(uint256 batchId) 
        public 
        view 
        batchExists(batchId) 
        returns (
            uint256 id,
            address farmer,
            string memory produceType,
            uint256 quantity,
            uint256 harvestDate,
            address currentOwner,
            string memory qualityRating,
            uint256[] memory priceHistory,
            address[] memory ownershipHistory
        ) 
    {
        ProduceBatch storage batch = batches[batchId];
        return (
            batch.id,
            batch.farmer,
            batch.produceType,
            batch.quantity,
            batch.harvestDate,
            batch.currentOwner,
            batch.qualityRating,
            batch.priceHistory,
            batch.ownershipHistory
        );
    }
    
    function verifyOwnership(uint256 batchId, address owner) 
        public 
        view 
        batchExists(batchId) 
        returns (bool) 
    {
        return batches[batchId].currentOwner == owner;
    }
    
    function getBatchHistory(uint256 batchId) 
        public 
        view 
        batchExists(batchId) 
        returns (address[] memory) 
    {
        return batches[batchId].ownershipHistory;
    }
}