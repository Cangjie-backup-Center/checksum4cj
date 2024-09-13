package checksum4cj

import crypto.digest.*
import std.convert.*
import std.crypto.digest.*
import encoding.hex.*
import encoding.base64.*
import std.io.*
import std.fs.*
import std.unicode.*

private const DEFAULT_ALGORITHM: String = "sha256"
private const DEFAULT_ENCODING: String = "hex"

public func checksum(data: String, algorithm!: String = DEFAULT_ALGORITHM, encoding!: String = DEFAULT_ENCODING): String {

    var instance: Digest
    let algorithmLower = algorithm.trim().toLower() // 统一转换为小写

    if (algorithmLower == "md5") {
        instance = MD5()
    } else if (algorithmLower == "sha1") {
        instance = SHA1()
    } else if (algorithmLower == "sha224") {
        instance = SHA224()
    } else if (algorithmLower == "sha256") {
        instance = SHA256()
    } else if (algorithmLower == "sha384") {
        instance = SHA384()
    } else if (algorithmLower == "sha512") {
        instance = SHA512()
    } else if (algorithmLower == "sm3") {
        instance = SM3()
    } else {
        println("Unknown algorithm: " + algorithm + " is currently not supported.")
        throw CryptoException()
    }
    return calculateAndEncode(instance, data, encoding)
}

public func checksum(data: Array<Byte>, algorithm!: String = DEFAULT_ALGORITHM, encoding!: String = DEFAULT_ENCODING): String {

    var instance: Digest
    let algorithmLower = algorithm.trim().toLower() // 统一转换为小写

    if (algorithmLower == "md5") {
        instance = MD5()
    } else if (algorithmLower == "sha1") {
        instance = SHA1()
    } else if (algorithmLower == "sha224") {
        instance = SHA224()
    } else if (algorithmLower == "sha256") {
        instance = SHA256()
    } else if (algorithmLower == "sha384") {
        instance = SHA384()
    } else if (algorithmLower == "sha512") {
        instance = SHA512()
    } else if (algorithmLower == "sm3") {
        instance = SM3()
    } else {
        println("Unknown algorithm: " + algorithm + " is currently not supported.")
        throw CryptoException()
    }
    return calculateAndEncode(instance, data, encoding)
}

public func checksumFile(file: String, algorithm!: String = DEFAULT_ALGORITHM, encoding!: String = DEFAULT_ENCODING): String {

    if (!File.exists(file)) {
        println("Not a valid file: " + file)
        throw FSException()
    }
    try {
        let input: Array<Byte> = File.readFrom(file)
        let hash: String = checksum(input, algorithm: algorithm, encoding: encoding)
        return hash // 计算文件哈希值

    } catch (e: FSException) {
        printException("Not a valid file: " + file, e)
    } catch (e: IllegalArgumentException) {
        printException("the file path is null or contains space characters: " + file, e)
    }
}

private func calculateAndEncode(instance: Digest, data: Array<Byte>, encoding: String): String {
    
    var md: Array<Byte> = digest(instance, data)
    return encodeResult(md, encoding)
}

private func calculateAndEncode(instance: Digest, data: String, encoding: String): String {

    var md: Array<Byte> = digest(instance, data)
    return encodeResult(md, encoding)
}

private func encodeResult(md: Array<Byte>, encoding: String): String {

    let encodingLower = encoding.trim().toLower() // 统一转换为小写

    if (encodingLower == "hex") {
        return toHexString(md)
    } else if (encodingLower == "base64") {
        return toBase64String(md)
    } else {
        println("Unknown encoding: " + encoding + ", defaulting to Hex encoding")
        return toHexString(md)
    }
}

// 统一的异常处理和抛出函数
private func printException(message: String, e: Exception) {
    // 打印异常信息
    println(message)
    println(e)
    throw e
}
