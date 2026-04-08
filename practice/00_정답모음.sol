// =============================================
// 정답 모음 (Answer Key)
// =============================================

// ----------------------------
// 실습 1: 상속 기본
// ----------------------------
// contract Dog ______ Animal
//              ↓
//              is

// ----------------------------
// 실습 2: 오버라이드
// ----------------------------
// function speak() public pure ________ returns (string memory)  → Animal
//                              ↓
//                              virtual
//
// function speak() public pure ________ returns (string memory)  → Dog, Cat
//                              ↓
//                              override

// ----------------------------
// 실습 3: 다중 상속
// ----------------------------
// function hello() public pure ________ returns ...  → A, B
//                              ↓
//                              virtual
//
// contract C is ________, ________
//               ↓         ↓
//               A         B
//
// function hello() public pure override(________, ________)
//                                       ↓         ↓
//                                       A         B

// ----------------------------
// 실습 4: super
// ----------------------------
// string memory parentSound = ________.speak()
//                              ↓
//                              super

// ----------------------------
// 실습 5: internal vs external
// ----------------------------
// function _secret() ________ pure   → Parent
//                    ↓
//                    internal
//
// return ________()             → reveal() 안
//        ↓
//        _secret
//
// function externalFunc() ________ pure
//                         ↓
//                         external
//
// return ________.externalFunc()   → callExternal() 안
//        ↓
//        this

// ----------------------------
// 실습 6: assert / revert / require
// ----------------------------
// ________(________ <= ________, "Insufficient balance")
// ↓        ↓          ↓
// require  amount     balance
//
// ________("Must be 18 or older")
// ↓
// revert
//
// ________(balance >= 0)
// ↓
// assert

// ----------------------------
// 실습 7: try / catch
// ----------------------------
// ________ calc.divide(a, b) returns (uint result)
// ↓
// try
//
// } ________ Error(string memory reason)
//   ↓
//   catch
//
// } ________
//   ↓
//   catch

// ----------------------------
// 실습 8: 모디파이어
// ----------------------------
// ________ onlyOwner()
// ↓
// modifier
//
// require(________ == owner, "Not the owner")
//         ↓
//         msg.sender
//
// ________;   (modifier 안 본문 실행 위치)
// ↓
// _;
//
// function changeOwner(...) public ________
//                                  ↓
//                                  onlyOwner
//
// require(________ >= amount, "Not enough ETH")
//         ↓
//         msg.value
//
// function buy() public ________ ________(100)
//                       ↓        ↓
//                       payable  costs
