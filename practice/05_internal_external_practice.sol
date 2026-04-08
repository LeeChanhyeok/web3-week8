// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// =============================================
// 실습 5: internal vs external 함수
// =============================================
// 빈칸을 채워서 접근 제어 차이를 확인해보세요!
//
// [실습 순서]
// 1. 빈칸을 채운 뒤 컴파일
// 2. Child 배포
// 3. reveal() 호출 → "internal secret" 확인
// 4. callExternal() 호출 → "external only" 확인
// 5. Remix에서 _secret() 버튼이 보이지 않는 것 확인!
// =============================================

contract Parent {
    // ❓ 빈칸: 자식 컨트랙트에서만 접근 가능한 접근 제어자를 채워보세요
    //          관례상 함수명 앞에 _ 를 붙입니다
    function _secret() ________ pure returns (string memory) {
        return "internal secret";
    }
}

contract Child is Parent {

    function reveal() public pure returns (string memory) {
        // ❓ 빈칸: 부모의 internal 함수를 호출해보세요
        return ________();
    }

    // ❓ 빈칸: 외부에서만 호출 가능한 접근 제어자를 채워보세요
    function externalFunc() ________ pure returns (string memory) {
        return "external only";
    }

    function callExternal() public view returns (string memory) {
        // ❓ 빈칸: 같은 컨트랙트 내에서 external 함수 호출 시 앞에 뭘 붙여야 할까요?
        return ________.externalFunc();
    }
}
