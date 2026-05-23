// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PancaDana {

    mapping(address => uint256) private balances;

    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);

    function deposit() external payable {

        require(msg.value > 0, "Jumlah harus lebih dari 0");

        balances[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(uint256 amount) external {

        require(amount > 0, "Jumlah tidak valid");

        require(
            balances[msg.sender] >= amount,
            "Saldo tidak cukup"
        );

        balances[msg.sender] -= amount;

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer gagal");

        emit Withdraw(msg.sender, amount);
    }

    function getBalance(address user)
        external
        view
        returns(uint256)
    {
        return balances[user];
    }
}
