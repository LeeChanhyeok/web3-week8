// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 1: 상속 기본 (Inheritance Basic)
// =============================================
// 목표: is 키워드로 부모 컨트랙트를 상속받고
//       부모의 함수를 자식에서 그대로 사용해보기
//
// [실습 순서]
// 1. Animal 컨트랙트 배포
// 2. Dog 컨트랙트 배포
// 3. Dog의 speak() 호출 → "..." 반환 확인
// 4. Dog의 name 변수 확인 → "Animal" 반환 확인
//    (부모의 변수를 그대로 물려받음)
// =============================================

contract Animal {
    string public name = "Animal";

    function speak() public pure returns (string memory) {
        return "...";
    }
}

// Dog은 Animal을 상속받음
// → Animal의 name, speak()를 그대로 사용 가능
contract Dog is Animal {
    // 아무것도 없어도 부모 것을 사용할 수 있음!
}
