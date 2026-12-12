namespace App

module Program =
    let f x = x

    let g x = x

    let h = f >> g

    [<EntryPoint>]
    let main _ = 0