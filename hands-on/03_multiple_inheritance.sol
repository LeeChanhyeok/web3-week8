// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 3: 다중 상속 (Multiple Inheritance)
// =============================================
// 목표: 두 부모를 동시에 상속하고
//       같은 이름의 함수를 override(A, B)로 처리해보기
//
// [실습 순서]
// 1. C 컨트랙트 배포
// 2. hello() 호출 → "Hello from C" 반환 확인
// 3. greet() 호출 → "Hi from A" 반환 확인
//    (A에만 있는 함수는 그대로 상속됨)
// =============================================

contract A {
    function hello() public pure virtual returns (string memory) {
        return "Hello from A";
    }

    function greet() public pure virtual returns (string memory) {
        return "Hi from A";
    }
}

contract B {
    function hello() public pure virtual returns (string memory) {
        return "Hello from B";
    }
}

// A와 B를 모두 상속
// hello()는 두 부모 모두에 있으므로 override(A, B) 필수
contract C is A, B {
    function hello() public pure override(A, B) returns (string memory) {
        return "Hello from C";
    }
    // greet()는 A에만 있으므로 자동 상속됨
}
