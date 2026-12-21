module App.Program.Tests

open Xunit
open App.Program

[<Fact>]
let Test1() =
    let actual = f 1
    let expected = 1
    Assert.Equal(expected, actual)

[<Fact>]
let Test2() =
    let actual = g 1
    let expected = 1
    Assert.Equal(expected, actual)

[<Fact>]
let Test3() =
    let actual = h 1
    let expected = 1
    Assert.Equal(expected, actual)

[<Fact>]
let Test4() =
    let actual = m 1 100000
    let expected = 100000
    Assert.Equal(expected, actual)
