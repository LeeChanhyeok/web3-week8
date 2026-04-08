// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 3: 다중 상속 (Multiple Inheritance)
// =============================================
// 빈칸을 채워서 다중 상속을 완성해보세요!
//
// [실습 순서]
// 1. 빈칸을 채운 뒤 컴파일
// 2. C 배포 → hello() → "Hello from C" 확인
// 3. C 배포 → greet() → "Hi from A" 확인 (자동 상속)
// =============================================

contract A {
    // ❓ 빈칸: 자식이 재정의 가능하도록 키워드를 채워보세요
    function hello() public pure ________ returns (string memory) {
        return "Hello from A";
    }

    function greet() public pure virtual returns (string memory) {
        return "Hi from A";
    }
}

contract B {
    // ❓ 빈칸: 동일하게 채워보세요
    function hello() public pure ________ returns (string memory) {
        return "Hello from B";
    }
}

// ❓ 빈칸: A와 B를 모두 상속받도록 채워보세요
contract C is ________, ________ {

    // ❓ 빈칸: 두 부모 모두에 hello()가 있을 때 override 옆에 뭘 써야 할까요?
    function hello() public pure override(________, ________) returns (string memory) {
        return "Hello from C";
    }
}
