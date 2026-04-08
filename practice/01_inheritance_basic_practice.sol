// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 1: 상속 기본 (Inheritance Basic)
// =============================================
// 빈칸을 채워서 상속 관계를 완성해보세요!
//
// [실습 순서]
// 1. 빈칸을 모두 채운 뒤 컴파일
// 2. Dog 컨트랙트 배포
// 3. speak() 호출 → "..." 반환 확인
// 4. name 변수 확인 → "Animal" 반환 확인
// =============================================

contract Animal {
    string public name = "Animal";

    function speak() public pure returns (string memory) {
        return "...";
    }
}

// ❓ 빈칸: Dog이 Animal을 상속받도록 키워드를 채워보세요
contract Dog ______ Animal {
    // 아무것도 없어도 부모 것을 사용할 수 있어요!
}
