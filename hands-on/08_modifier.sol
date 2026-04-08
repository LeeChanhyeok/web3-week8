// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 8: 모디파이어 (Modifier)
// =============================================
// 목표: modifier로 공통 접근 제어 로직을 적용해보기
//
// [실습 순서]
// 1. Owned 배포 (배포자가 owner가 됨)
// 2. owner 변수 확인 → 배포한 주소 확인
//
// [onlyOwner 테스트]
// 3. changeOwner(다른주소) 호출 → 성공
// 4. owner 변수 확인 → 새 주소로 바뀜
//
// [다른 계정으로 테스트]
// 5. Remix에서 계정 변경 후 changeOwner() 호출
//    → "Not the owner" 에러 확인
//
// [추가 실습]
// 6. costs(100) modifier 적용된 buy() 호출
//    → 100 wei 이상 보내면 성공, 미만이면 실패
// =============================================

contract Owned {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // modifier 정의: owner만 실행 가능
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _; // 여기서 실제 함수 본문이 실행됨
    }

    // modifier 적용: onlyOwner가 먼저 검사 후 실행
    function changeOwner(address newOwner) public onlyOwner {
        owner = newOwner;
    }

    // 추가 실습: 최소 금액 modifier
    modifier costs(uint amount) {
        require(msg.value >= amount, "Not enough ETH");
        _;
    }

    // 100 wei 이상 보내야 실행되는 함수
    function buy() public payable costs(100) returns (string memory) {
        return "Purchase success!";
    }
}
