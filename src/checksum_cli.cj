package checksum4cj

import crypto.crypto.*
import std.argopt.*
import std.console.*
import std.os.*
import std.io.*
import std.fs.*
import encoding.base64.*
import encoding.hex.*

// main.cj
main(args: Array<String>): Unit {
    // 定义短参数和长参数
    let shortArgName: String = "a:e:v" // 短参数 -a 和 -v 和 -e
    let longArgName: Array<String> = ["--algorithm", "--encoding", "--verbose"]

    // 创建 ArgOpt 实例解析参数
    let ao: ArgOpt = ArgOpt(args, shortArgName, longArgName)

    // 获取解析的参数值
    var algorithm: String = ao.getArg("-a") ?? "sha256" // 获取 -a 参数，默认值为 sha256
    var encoding: String = ao.getArg("-e") ?? "hex" // 获取 -e 参数，默认值为 hex
    var verbose: Bool = ao.getArg("--verbose") != None || ao.getArg("-v") != None // 获取 --verbose 参数或 -v 参数

    // 获取文件列表
    let fileArgs: Array<String> = ao.getUnparseArgs() // 获取未解析的参数，如文件名

    // 处理文件
    if (fileArgs.size > 0) {
        for (file in fileArgs) {
            processFile(file, algorithm, verbose, encoding) // 处理每个文件
        }
    } else {
        processStdin(algorithm, verbose, encoding) // 如果没有文件参数，则处理标准输入
    }
}

func processStdin(algorithm: String, verbose: Bool, encoding: String): Unit {

    if (verbose) {
        println("Processing stdin...")
    }

    try {
        let input = Console.stdIn.readln() // 读取标准输入
        try {
            let data = input.getOrThrow() // 获取输入数据
            let hash: String = checksum(data, algorithm: algorithm, encoding: encoding) // 计算哈希值
            println(hash)
        } catch (e: NoneValueException) {
            println("Input is None")
            println(e)
        }
    } catch (e: IllegalArgumentException) {
        println("Input only supports UTF-8 encoding")
        println(e)
    } catch (e: IOException) {
        println("Failed to read from stdin due to an I/O exception.")
        println(e)
    }
}

func processFile(file: String, algorithm: String, verbose: Bool, encoding: String): Unit {

    if (verbose) {
        println("Processing file: " + file)
    }

    let stat: Bool = File.exists(file) // 检查文件是否存在

    if (!stat) {
        if (verbose) {
            println("Not a valid file: " + file)
        }
        return
    }

    let hash: String = checksumFile(file, algorithm: algorithm, encoding: encoding) // 计算文件哈希值
    println(hash + "  " + file)
}
