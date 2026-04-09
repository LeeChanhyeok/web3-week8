// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

contract TryCatch {
    event ErrorReason1(string reason);
    event ErrorReason2(uint errorCode);
    event ErrorReason3(bytes lowLevelData);

    function outputOnlyOne(uint num) public pure returns(uint){
        if(num >= 2){
            revert("num should be 1");
        }
        if(num == 0){
            assert(false);
            //1/num;
        }
        return 1;
    }

    function outputOnlyOneTryCatch(uint num) public returns(uint256, bool){
        try this.outputOnlyOne(num) returns (uint value){
            return (value, true);
        } catch Error(string memory reason) {
            emit ErrorReason1(reason);
            return (0, false);
        } catch Panic(uint errorCode) {
            emit ErrorReason2(errorCode);
            return (0, false);
        } catch (bytes memory lowLevelData) {
            emit ErrorReason3(lowLevelData);
            return (0, false);
        }
    }
}
