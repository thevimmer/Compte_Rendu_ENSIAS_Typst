#let _box(body, fill: luma(245), stroke: 0.5pt + luma(210)) = block(
  fill: fill,
  stroke: stroke,
  radius: 4pt,
  inset: 10pt,
  width: 100%,
  body,
)

#let _hash(value) = {
  let hash = 0
  for byte in array(bytes(value)) {
    hash = calc.rem(hash * 31 + byte, 1000000007)
  }
  str(value.len()) + "-" + str(hash)
}

#let code-tools(read-project) = {
  let doc-dir = sys.inputs.at("compte_rendu-doc-dir", default: "/")
  let scanning = sys.inputs.at("compte_rendu-scan", default: "false") == "true"

  let render-output(request, label) = {
    // A label makes the request discoverable by the external runner.
    [#metadata(request) <compte_rendu-code-request>]
    if not scanning {
      v(-0.4em)
      _box(
        fill: luma(238),
        stroke: (left: 2.5pt + luma(100), rest: 0.5pt + luma(210)),
      )[
        #if label != none {
          text(size: 8.5pt, weight: "bold", fill: luma(90))[#label]
          v(-0.3em)
        }
        #raw(read-project("/.typst-out/" + request.key + ".out"), block: true)
      ]
    }
  }

  let code-file(file, lang: auto, label: "Output :", output: true, cmd: auto) = {
    let detected-lang = if lang == auto { file.split(".").last() } else { lang }
    let root-path = if file.starts-with("/") { file } else { doc-dir + file }
    _box(raw(read-project(root-path), lang: detected-lang, block: true))
    if output {
      let command = if cmd == auto { none } else { cmd }
      let key = "file-" + _hash(repr((root-path, detected-lang, command)))
      render-output((
        kind: "file",
        key: key,
        file: root-path,
        lang: detected-lang,
        cmd: command,
      ), label)
    }
  }

  let code-run(code, id: none, label: "Output :", output: true, cmd: auto) = {
    _box(code)
    if output {
      let command = if cmd == auto { none } else { cmd }
      let key = "inline-" + _hash(repr((code.text, code.lang, id, command)))
      render-output((
        kind: "inline",
        key: key,
        code: code.text,
        lang: code.lang,
        cmd: command,
      ), label)
    }
  }

  (code-file, code-run)
}
