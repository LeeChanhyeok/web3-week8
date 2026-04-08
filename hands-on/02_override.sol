// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 2: 오버라이드 (Override)
// =============================================
// 목표: virtual / override 키워드로
//       부모 함수를 자식에서 재정의해보기
//
// [실습 순서]
// 1. Dog 컨트랙트 배포
// 2. speak() 호출 → "Woof!" 반환 확인
//    (부모의 "..." 대신 재정의된 값이 나옴)
// 3. Cat 컨트랙트 배포
// 4. speak() 호출 → "Meow!" 반환 확인
// =============================================

contract Animal {
    // virtual: 자식이 재정의할 수 있도록 허용
    function speak() public pure virtual returns (string memory) {
        return "...";
    }
}

contract Dog is Animal {
    // override: 부모 함수를 재정의
    function speak() public pure override returns (string memory) {
        return "Woof!";
    }
}

contract Cat is Animal {
    function speak() public pure override returns (string memory) {
        return "Meow!";
    }
}
