package checksumcj.test

import std.unittest.*
import std.unittest.testmacro.*
import checksumcj.*
import std.os.*
import std.fs.Directory
import std.fs.FSException

//github的所有单元测试
@Test
func testChecksum(){
    @Expect(checksum("dshaw"), "650a94547ad8ff00d5c5e3c8d54e8503d566b8ab0029dc289b5bb4294e39b92a")
    @Expect(checksum("1234567890~!@#$%^&*()_+"), "cbfd8eb072b509a43c8171f735864e09e7df0ebf538d8c756d27891069c78f47")
    @Expect(checksum("𠜎"),"8d10a48685dbc34484696de7ea7434d80a54c1d60100530faccf697463ef19c9")
}

@Test
func testchecksumFile(){

    @Expect(checksumFile("src/test/fixtures/dshaw.txt"), "650a94547ad8ff00d5c5e3c8d54e8503d566b8ab0029dc289b5bb4294e39b92a")
    @Expect(checksumFile("src/test/fixtures/1px.gif"), "db7164038271366318dc041126f07aafe9bf671340966f4765948d0b07f6c5cc")
    @AssertThrows[FSException](checksumFile("src/test/idontexist.text"))
}

@Test
func testChecksum_base64(){
    @Expect(checksum("dshaw",encoding: "base64"), "ZQqUVHrY/wDVxePI1U6FA9VmuKsAKdwom1u0KU45uSo=")
    @Expect(checksum("1234567890~!@#$%^&*()_+",encoding: "base64"), "y/2OsHK1CaQ8gXH3NYZOCeffDr9TjYx1bSeJEGnHj0c=")
}

@Test
func testchecksumFile_base64(){
    @Expect(checksumFile("src/test/fixtures/dshaw.txt",encoding: "base64"), "ZQqUVHrY/wDVxePI1U6FA9VmuKsAKdwom1u0KU45uSo=")
    @Expect(checksumFile("src/test/fixtures/1px.gif",encoding: "base64"), "23FkA4JxNmMY3AQRJvB6r+m/ZxNAlm9HZZSNCwf2xcw=")
    @AssertThrows[FSException](checksumFile("src/test/idontexist.text"))
}



