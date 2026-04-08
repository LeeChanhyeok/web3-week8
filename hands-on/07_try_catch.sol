// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 7: try / catch
// =============================================
// 목표: 외부 컨트랙트 호출 실패를 catch로 처리해보기
//
// [실습 순서]
// 1. Caller 배포 (내부에서 Calculator를 자동 생성)
//
// [성공 케이스]
// 2. tryDivide(10, 2) 호출
//    → lastResult 확인: "Success: 5"
//
// [실패 케이스]
// 3. tryDivide(10, 0) 호출
//    → lastResult 확인: "Cannot divide by zero"
//      (에러가 catch로 잡혀 트랜잭션은 성공)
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
        try calc.divide(a, b) returns (uint result) {
            // 성공 시 실행
            lastResult = string(abi.encodePacked(
                "Success: ", uint2str(result)
            ));
        } catch Error(string memory reason) {
            // require / revert 메시지 캐치
            lastResult = reason;
        } catch {
            // 그 외 모든 에러
            lastResult = "Unknown error";
        }
    }

    // uint → string 변환 헬퍼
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
