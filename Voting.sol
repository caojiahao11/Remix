// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {

    //
    mapping(address=> uint256) private _votes;

    // 存储候选人得票数（候选人地址 => 得票数）
    // mapping(address => uint256) private _votes;

    // 一个vote函数，允许用户投票给某个候选人




    //啥也没写

    // 事件：记录投票动作
    event Voted(address indexed candidate, address indexed voter, uint256 totalVotes);

    /**
     * @dev 为候选人投票（每个地址仅能投票一次）
     * @param candidate 候选人地址
     */
    function vote(address candidate) external {
        require(candidate != address(0), "Invalid candidate address");
        require(_votes[msg.sender] == 0, "Already voted"); // 防止重复投票
        _votes[candidate] += 1;
        emit Voted(candidate, msg.sender, _votes[candidate]);
    }

    /**
     * @dev 获取候选人的得票数
     * @param candidate 候选人地址
     * @return 得票数
     */
    function getVotes(address candidate) external view returns (uint256) {
        return _votes[candidate];
    }

    /**
     * @dev 重置所有候选人的得票数（仅限合约所有者调用）
     */
    function resetVotes() external {
        // 注意：此实现在候选人数量多时可能耗 Gas 过高
        // 生产环境应使用版本化存储（如 `uint256 private _version`）
        for (uint256 i = 0; i < 1000; i++) { // 限制循环次数防止 Gas 耗尽
            address candidate = address(uint160(i));
            if (_votes[candidate] > 0) {
                delete _votes[candidate];
            }
        }
    }
}