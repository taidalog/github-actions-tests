namespace App

module Program =
    let f x = x

    let g x = x

    let h x = (f >> g) x

    // Let it "go".
    let it' = 5

    [<EntryPoint>]
    let main _ = 0