// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 6: assert / revert / require
// =============================================
// 목표: 세 가지 에러 처리 방식의 차이 체험
//
// [실습 순서]
// 1. ErrorExample 배포 (초기 balance = 100)
//
// [require 테스트]
// 2. withdraw(50) 호출 → 성공, balance = 50
// 3. withdraw(200) 호출 → 실패 "Insufficient balance" 에러 확인
//
// [revert 테스트]
// 4. checkAge(20) 호출 → 성공
// 5. checkAge(15) 호출 → 실패 "Must be 18 or older" 에러 확인
//
// [assert 테스트]
// 6. assertTest() 호출 → 성공 (balance >= 0 이므로)
// =============================================

contract ErrorExample {
    uint public balance = 100;

    // require: 조건 false 시 남은 가스 반환 + 트랜잭션 취소
    // 주로 입력값 검증에 사용
    function withdraw(uint amount) public {
        require(amount <= balance, "Insufficient balance");
        balance -= amount;
    }

    // revert: 조건 없이 강제 취소
    // 복잡한 조건 분기 처리 시 사용
    function checkAge(uint age) public pure {
        if (age < 18) {
            revert("Must be 18 or older");
        }
    }

    // assert: 절대 발생하면 안 되는 상황 체크
    // 내부 오류 감지용 (가스 전부 소모)
    function assertTest() public view {
        assert(balance >= 0);
    }
}
