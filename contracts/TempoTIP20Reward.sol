// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TempoTIP20Reward {
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    mapping(address => uint256) public pendingRewards;
    address public rewardRecipient;
    address public owner;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event RewardRecipientSet(address indexed recipient);
    event RewardDistributed(address indexed to, uint256 amount);
    event RewardClaimed(address indexed by, uint256 amount);

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _initialSupply;
        owner = msg.sender;

        balanceOf[msg.sender] = _initialSupply;
        emit Transfer(address(0), msg.sender, _initialSupply);
    }

    function transfer(address to, uint256 value) public returns (bool) {
        require(balanceOf[msg.sender] >= value, "balance too low");

        balanceOf[msg.sender] -= value;
        balanceOf[to] += value;

        emit Transfer(msg.sender, to, value);
        return true;
    }

    function approve(address spender, uint256 value) public returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        require(balanceOf[from] >= value, "balance too low");
        require(allowance[from][msg.sender] >= value, "allowance too low");

        allowance[from][msg.sender] -= value;
        balanceOf[from] -= value;
        balanceOf[to] += value;

        emit Transfer(from, to, value);
        return true;
    }

    function setRewardRecipient(address recipient) external {
        rewardRecipient = recipient;
        emit RewardRecipientSet(recipient);
    }

    function distributeReward(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "not enough tokens");

        balanceOf[msg.sender] -= amount;
        pendingRewards[rewardRecipient] += amount;

        emit RewardDistributed(rewardRecipient, amount);
    }

    function claimRewards() external {
        uint256 amount = pendingRewards[msg.sender];
        require(amount > 0, "no rewards");

        pendingRewards[msg.sender] = 0;
        balanceOf[msg.sender] += amount;

        emit RewardClaimed(msg.sender, amount);
    }
}
