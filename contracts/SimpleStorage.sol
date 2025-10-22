// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleStorage {
    uint256 public myFavoriteNumber; // ini dibuat public agar bisa diakses di contract

    uint256[] listOfNumbers; // this is how we make an array

    struct Person{ // this is same like type 
        uint256 favoriteNumber;
        string name;
    }

    // dynamic array
    Person[] public listOfPeople;

    // mapping
    mapping(string => uint256) public nameToFavoriteNumber;

    Person public yuda = Person(7, "Yuda"); // this is how to use struct in variable in simple way
    Person public ucup = Person({favoriteNumber: 7, name: "Ucup"}); // this is how to use struct in variable in complex way

    // kek gini kan function yang changing state dalam proses nya, makanya tombol nya oren
    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;
    }

    // view, pure itu cuma ngebaca state, bukan proses gitu
    function retrieve() public view returns (uint256) { // ini adalah cara lain selain public utk lihat
        return myFavoriteNumber;
    } 

    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        // Person memory newPerson = Person(_favoriteNumber, _name); // first cara
        Person memory newPerson = Person({favoriteNumber: _favoriteNumber, name: _name}); // second cara

        listOfPeople.push(newPerson);
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}