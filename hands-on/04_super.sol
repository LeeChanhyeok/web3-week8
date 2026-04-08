// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 4: super 키워드
// =============================================
// 목표: override 하면서 부모 함수도 함께 실행해보기
//
// [실습 순서]
// 1. Dog 컨트랙트 배포
// 2. speak() 호출 → "Animal sound + Woof!" 반환 확인
//    (부모 결과 + 자식 결과가 합쳐짐)
// 3. getLog() 호출 → 로그 배열 확인
// =============================================

contract Animal {
    function speak() public pure virtual returns (string memory) {
        return "Animal sound";
    }
}

contract Dog is Animal {
    function speak() public pure override returns (string memory) {
        // super.speak() → 부모 Animal의 speak() 호출
        string memory parentSound = super.speak();
        return string(abi.encodePacked(parentSound, " + Woof!"));
    }
}
