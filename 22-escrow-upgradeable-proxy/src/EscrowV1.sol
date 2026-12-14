// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract EscrowV1 is Initializable, UUPSUpgradeable, OwnableUpgradeable, ReentrancyGuard {
    enum Status { Created, Funded, Accepted, Released, Disputed, Refunded }

    struct Deal {
        address buyer;
        address seller;
        address arbitrator;
        uint256 amount;
        Status status;
    }

    uint256 public nextDealId;
    mapping(uint256 => Deal) public deals;

    event EscrowCreated(uint256 indexed dealId, address indexed buyer, address indexed seller, address arbitrator, uint256 amount);
    event FundsDeposited(uint256 indexed dealId, uint256 amount);
    event EscrowAccepted(uint256 indexed dealId);
    event FundsReleased(uint256 indexed dealId, address indexed seller, uint256 amount);
    event DisputeRaised(uint256 indexed dealId, address indexed raisedBy);
    event DisputeResolved(uint256 indexed dealId, bool paidSeller);
    event BuyerRefunded(uint256 indexed dealId, uint256 amount);

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() { _disableInitializers(); }

    function initialize(address initialOwner) external initializer {
        __Ownable_init(initialOwner);
        nextDealId = 1;
        nextDealId = 1;
    }

    function _authorizeUpgrade(address) internal override onlyOwner {}

    function createEscrow(address seller, address arbitrator, uint256 amount) external returns (uint256 dealId) {
        require(seller != address(0) && arbitrator != address(0), "Zero address");
        require(seller != msg.sender && arbitrator != msg.sender && arbitrator != seller, "Roles must differ");
        require(amount > 0, "Amount zero");
        dealId = nextDealId++;
        deals[dealId] = Deal(msg.sender, seller, arbitrator, amount, Status.Created);
        emit EscrowCreated(dealId, msg.sender, seller, arbitrator, amount);
    }

    function depositFunds(uint256 dealId) external payable {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.buyer, "Only buyer");
        require(deal.status == Status.Created, "Wrong status");
        require(msg.value == deal.amount, "Wrong amount");
        deal.status = Status.Funded;
        emit FundsDeposited(dealId, msg.value);
    }

    function acceptEscrow(uint256 dealId) external {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.seller, "Only seller");
        require(deal.status == Status.Funded, "Wrong status");
        deal.status = Status.Accepted;
        emit EscrowAccepted(dealId);
    }

    function releaseFunds(uint256 dealId) external nonReentrant {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.buyer, "Only buyer");
        require(deal.status == Status.Accepted, "Wrong status");
        deal.status = Status.Released;
        (bool ok, ) = deal.seller.call{value: deal.amount}("");
        require(ok, "Transfer failed");
        emit FundsReleased(dealId, deal.seller, deal.amount);
    }

    function raiseDispute(uint256 dealId) external {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.buyer || msg.sender == deal.seller, "Only buyer or seller");
        require(deal.status == Status.Funded || deal.status == Status.Accepted, "Wrong status");
        deal.status = Status.Disputed;
        emit DisputeRaised(dealId, msg.sender);
    }

    function resolveDispute(uint256 dealId, bool paySeller) external nonReentrant {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.arbitrator, "Only arbitrator");
        require(deal.status == Status.Disputed, "Wrong status");
        address receiver = paySeller ? deal.seller : deal.buyer;
        deal.status = paySeller ? Status.Released : Status.Refunded;
        (bool ok, ) = receiver.call{value: deal.amount}("");
        require(ok, "Transfer failed");
        emit DisputeResolved(dealId, paySeller);
    }

    function refundBuyer(uint256 dealId) external nonReentrant {
        Deal storage deal = deals[dealId];
        require(msg.sender == deal.seller, "Only seller");
        require(deal.status == Status.Funded || deal.status == Status.Accepted, "Wrong status");
        deal.status = Status.Refunded;
        (bool ok, ) = deal.buyer.call{value: deal.amount}("");
        require(ok, "Transfer failed");
        emit BuyerRefunded(dealId, deal.amount);
    }

    function getDeal(uint256 dealId) external view returns (Deal memory) {
        return deals[dealId];
    }

    function version() external pure virtual returns (uint256) {
        return 1;
    }
}
