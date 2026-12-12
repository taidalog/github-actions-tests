namespace App

module Program =
    let f x = x

    let g x = x

    let h x = (f >> g) x

    let it' = "go"

    [<EntryPoint>]
    let main _ = 0