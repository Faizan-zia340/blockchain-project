// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function balanceOf(address account) external view returns (uint256);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
}

library Client {
    struct EVMTokenAmount {
        address token;
        uint256 amount;
    }

    struct EVM2AnyMessage {
        bytes receiver;
        bytes data;
        EVMTokenAmount[] tokenAmounts;
        address feeToken;
        bytes extraArgs;
    }

    struct EVMExtraArgsV1 {
        uint256 gasLimit;
    }

    function _argsToBytes(EVMExtraArgsV1 memory extraArgs) internal pure returns (bytes memory) {
        return abi.encodeWithSignature("CCIP EVMExtraArgsV1", extraArgs.gasLimit);
    }
}

interface IRouterClient {
    function isChainSupported(uint64 chainSelector) external view returns (bool);
    function getFee(uint64 destinationChainSelector, Client.EVM2AnyMessage memory message) external view returns (uint256);
    function ccipSend(uint64 destinationChainSelector, Client.EVM2AnyMessage memory message) external payable returns (bytes32);
}

contract CCIPTokenSender {
    IRouterClient public immutable router;
    IERC20 public immutable link;
    address public immutable owner;
    mapping(uint64 => bool) public allowedDestination;

    event DestinationAllowed(uint64 indexed chainSelector, bool allowed);
    event TokensSent(bytes32 indexed messageId, uint64 indexed destinationChainSelector, address receiver, address token, uint256 amount, uint256 fee);

    constructor(address routerAddress, address linkAddress) {
        router = IRouterClient(routerAddress);
        link = IERC20(linkAddress);
        owner = msg.sender;
    }

    function allowDestination(uint64 chainSelector, bool allowed) external {
        require(msg.sender == owner, "Only owner");
        allowedDestination[chainSelector] = allowed;
        emit DestinationAllowed(chainSelector, allowed);
    }

    function buildMessage(address receiver, address token, uint256 amount) public view returns (Client.EVM2AnyMessage memory) {
        Client.EVMTokenAmount[] memory tokenAmounts = new Client.EVMTokenAmount[](1);
        tokenAmounts[0] = Client.EVMTokenAmount({token: token, amount: amount});
        return Client.EVM2AnyMessage({
            receiver: abi.encode(receiver),
            data: "",
            tokenAmounts: tokenAmounts,
            feeToken: address(link),
            extraArgs: Client._argsToBytes(Client.EVMExtraArgsV1({gasLimit: 0}))
        });
    }

    function quoteFee(uint64 destinationChainSelector, address receiver, address token, uint256 amount) external view returns (uint256) {
        return router.getFee(destinationChainSelector, buildMessage(receiver, token, amount));
    }

    function sendTokens(uint64 destinationChainSelector, address receiver, address token, uint256 amount) external returns (bytes32 messageId) {
        require(allowedDestination[destinationChainSelector], "Destination not allowed");
        require(router.isChainSupported(destinationChainSelector), "Chain not supported");
        require(amount > 0, "Amount zero");

        Client.EVM2AnyMessage memory message = buildMessage(receiver, token, amount);
        uint256 fee = router.getFee(destinationChainSelector, message);

        require(IERC20(token).transferFrom(msg.sender, address(this), amount), "Token transfer failed");
        require(link.transferFrom(msg.sender, address(this), fee), "LINK transfer failed");
        require(IERC20(token).approve(address(router), amount), "Token approve failed");
        require(link.approve(address(router), fee), "LINK approve failed");

        messageId = router.ccipSend(destinationChainSelector, message);
        emit TokensSent(messageId, destinationChainSelector, receiver, token, amount, fee);
    }
}
