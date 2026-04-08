// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 7: try / catch
// =============================================
// 빈칸을 채워서 에러를 안전하게 잡아보세요!
//
// [실습 순서]
// 1. 빈칸을 채운 뒤 컴파일 & Caller 배포
//
// [성공 케이스]
// 2. tryDivide(10, 2) → lastResult: "Success: 5" 확인
//
// [실패 케이스]
// 3. tryDivide(10, 0) → lastResult: "Cannot divide by zero" 확인
//    (에러가 catch로 잡혀서 트랜잭션 자체는 성공!)
// =============================================

contract Calculator {
    function divide(uint a, uint b) public pure returns (uint) {
        require(b != 0, "Cannot divide by zero");
        return a / b;
    }
}

contract Caller {
    Calculator calc = new Calculator();
    string public lastResult;

    function tryDivide(uint a, uint b) public {
        // ❓ 빈칸: 외부 함수 호출을 try로 감싸보세요
        ________ calc.divide(a, b) returns (uint result) {
            lastResult = string(abi.encodePacked(
                "Success: ", uint2str(result)
            ));
        // ❓ 빈칸: revert/require 메시지를 잡는 catch 구문을 채워보세요
        } ________ Error(string memory reason) {
            lastResult = reason;
        // ❓ 빈칸: 나머지 모든 에러를 잡는 catch 구문을 채워보세요
        } ________ {
            lastResult = "Unknown error";
        }
    }

    function uint2str(uint v) internal pure returns (string memory) {
        if (v == 0) return "0";
        uint temp = v;
        uint digits;
        while (temp != 0) { digits++; temp /= 10; }
        bytes memory buf = new bytes(digits);
        while (v != 0) { digits--; buf[digits] = bytes1(uint8(48 + v % 10)); v /= 10; }
        return string(buf);
    }
}
