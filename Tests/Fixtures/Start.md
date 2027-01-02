`swift run --traits Generator "Amazon SSM Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.SSM.client(credential:region:now:over:)` signs each call.

A type that holds a value Amazon calls sensitive, such as the value of a parameter, the parameters of a command or a temporary credential, prints `hidden` in its place, and a failure holds no part of a reply it could not read. The value itself, once taken out, prints as any text: do not log it.
