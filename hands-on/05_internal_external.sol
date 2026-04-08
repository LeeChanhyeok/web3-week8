// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 5: internal vs external 함수
// =============================================
// 목표: 접근 제어 차이를 직접 확인해보기
//
// [실습 순서]
// 1. Child 컨트랙트 배포
// 2. reveal() 호출 → "internal secret" 반환 확인
//    (_secret은 internal이라 자식에서 직접 호출 가능)
// 3. callExternal() 호출 → "external only" 반환 확인
//    (external 함수는 this.함수명()으로 호출)
//
// [추가 실습]
// Remix에서 _secret()을 직접 호출해보기
// → 버튼이 보이지 않음 (외부에서 접근 불가)
// =============================================

contract Parent {
    // internal + 언더바(_) 관례
    // → 이 컨트랙트 + 자식에서만 호출 가능
    function _secret() internal pure returns (string memory) {
        return "internal secret";
    }
}

contract Child is Parent {
    // 자식에서 부모의 internal 함수 호출 가능
    function reveal() public pure returns (string memory) {
        return _secret();
    }

    // external: 외부에서만 호출 가능
    function externalFunc() external pure returns (string memory) {
        return "external only";
    }

    // 같은 컨트랙트 내에서 external 함수 호출 시 this. 필요
    function callExternal() public view returns (string memory) {
        return this.externalFunc();
    }
}
