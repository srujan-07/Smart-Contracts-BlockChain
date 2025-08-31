//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;
import {SimpleStorage} from "./SimpleStorage.sol";
contract StorageFactory{
    SimpleStorage [] listOfSimpleStorage;

    function createSimpleStorageContract() public{
        listOfSimpleStorage.push(new SimpleStorage());
    }
    function sfStore(uint256 _index, uint256 _fav) public{
        listOfSimpleStorage[_index].store(_fav);
    }
    function show(uint256 _index) public view returns(uint256){
        return listOfSimpleStorage[_index].retrieve();
    }
}