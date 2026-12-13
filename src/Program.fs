namespace App

module Program =
    let f x = x

    let g x = x

    let h x = (f >> g) x

    // Let it "go".
    let it' = 5

    // Uh uh uh (Yeah)
    let me = "be with you."

    // I know I've
    let you = "down"

    [<EntryPoint>]
    let main _ = 0