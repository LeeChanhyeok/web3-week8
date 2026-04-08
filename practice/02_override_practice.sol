// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 2: 오버라이드 (Override)
// =============================================
// 빈칸을 채워서 오버라이드를 완성해보세요!
//
// [실습 순서]
// 1. 빈칸을 채운 뒤 컴파일
// 2. Dog 배포 → speak() → "Woof!" 확인
// 3. Cat 배포 → speak() → "Meow!" 확인
// =============================================

contract Animal {
    // ❓ 빈칸: 자식이 재정의할 수 있도록 키워드를 추가하세요
    function speak() public pure ________ returns (string memory) {
        return "...";
    }
}

contract Dog is Animal {
    // ❓ 빈칸: 부모 함수를 재정의하는 키워드를 채워보세요
    function speak() public pure ________ returns (string memory) {
        return "Woof!";
    }
}

contract Cat is Animal {
    // ❓ 빈칸: Cat도 동일하게 채워보세요
    function speak() public pure ________ returns (string memory) {
        return "Meow!";
    }
}
