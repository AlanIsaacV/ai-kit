# Where the declarations fall short

Read by `bootstrap` at step 2 when there is no example file or it is visibly
shorter than the surface it configures, when a manifest of a language step 2 does
not name turns up, or when the repository declares none of this.

Then the part the declarations cannot give you, stated as its own thing so
nobody mistakes it for inventory: **a repository with no example file is not a
repository with no configuration.** When there is no example file, or when the
example file is visibly shorter than the surface it configures, read the source
for the variables it consumes — `os.Getenv` and `os.LookupEnv` in Go,
`os.environ` and `os.getenv` in Python, `process.env` in
TypeScript/JavaScript, `std::env::var` in Rust — and record each one with the
`path:line` it was read at. That is a *read*, not a declaration, and it is
recorded as one. It is also the single most common gap in this whole procedure,
because an uncommitted `.env` leaves no trace at all.

**f. Anything else that declares itself.** The four languages above are the ones
this procedure names, and they are not the world. A `pom.xml`, `build.gradle`,
`Gemfile`, `composer.json`, `CMakeLists.txt`, `mix.exs`, `pubspec.yaml` or
`*.csproj` is read the same way: find what it declares as its name, its
entrypoint and its runnable tasks, and record those with paths. **An
unrecognised manifest is reported by name and read literally, never skipped** —
skipping it is how the previous system's detector produced a README for half a
repository without ever saying which half.

**When the repository declares none of this** — no manifest, no runner, no CI, no
example file — say exactly that. Do not assemble a plausible quickstart out of
what repositories like this one usually do; a fabricated command is worse than an
absent one, because the reader will run it. What the inventory holds in that case
is the surface list from (a), and the quickstart is asked for in step 3 as the one
thing only the user knows. If they do not know either, the README says the build
command is not declared anywhere in the repository, which is a true and useful
sentence.
