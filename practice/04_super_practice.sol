// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 4: super 키워드
// =============================================
// 빈칸을 채워서 부모 함수를 함께 호출해보세요!
//
// [실습 순서]
// 1. 빈칸을 채운 뒤 컴파일
// 2. Dog 배포 → speak() 호출
//    → "Animal sound + Woof!" 반환 확인
// =============================================

contract Animal {
    function speak() public pure virtual returns (string memory) {
        return "Animal sound";
    }
}

contract Dog is Animal {
    function speak() public pure override returns (string memory) {
        // ❓ 빈칸: 부모의 speak()를 호출하는 코드를 채워보세요
        string memory parentSound = ________.speak();

        return string(abi.encodePacked(parentSound, " + Woof!"));
    }
}
