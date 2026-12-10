BEGIN {
  sfile = dir "/map-status.txt"
  while ((getline line < sfile) > 0) {
    tab = index(line, "\t")
    path = substr(line, tab + 1)
    status[path] = substr(line, 1, 1)
    order[++n] = path
  }
  close(sfile)
  lfile = dir "/map-log.txt"
  while ((getline line < lfile) > 0) {
    if (substr(line, 1, 1) == "\001") {
      tab = index(line, "\t")
      hash[++nc] = substr(line, 2, tab - 2)
      subject = substr(line, tab + 1)
      if (match(subject, /^[A-Za-z]+ ?\([^() ]+\)!?:/)) {
        s = substr(subject, index(subject, "(") + 1)
        scope[nc] = tolower(substr(s, 1, index(s, ")") - 1))
        scoped = 1
      }
      continue
    }
    if (line == "") continue
    split(line, f, "\t")
    path = substr(line, length(f[1]) + length(f[2]) + 3)
    k = split(path, seg, "/")
    key = (k >= 3) ? seg[1] "/" seg[2] : (k == 2) ? seg[1] : "raiz"
    if (!((nc, key) in weight)) keys[nc, ++nkeys[nc]] = key
    weight[nc, key] += (f[1] == "-" ? 0 : f[1]) + (f[2] == "-" ? 0 : f[2])
    if (path in status) touched[nc, ++ntouched[nc]] = path
  }
  close(lfile)
  for (c = 1; c <= nc; c++) {
    t = hash[c]
    if (c in scope) t = scope[c]
    else if (!scoped) {
      best = -1
      for (i = 1; i <= nkeys[c]; i++) {
        key = keys[c, i]
        if (weight[c, key] > best || (weight[c, key] == best && key < t)) { t = key; best = weight[c, key] }
      }
    }
    if (!(t in commits)) names[++m] = t
    sep = (t in commits) ? " " : ""
    commits[t] = commits[t] sep hash[c]
    ncommits[t]++
    for (i = 1; i <= ntouched[c]; i++) {
      line = touched[c, i]
      if ((t, line) in has) continue
      has[t, line] = 1
      files[t]++
      if (status[line] == "A") added[t]++
      else if (status[line] == "D") deleted[t]++
      else modified[t]++
      sep = (line in owners) ? " " : ""
      owners[line] = owners[line] sep t
      nowners[line]++
    }
  }
  for (i = 1; i <= n; i++) {
    p = order[i]
    if (nowners[p] < 2) continue
    k = split(owners[p], o, " ")
    for (j = 1; j <= k; j++) shared[o[j]]++
  }
  for (i = 2; i <= m; i++) {
    x = names[i]
    for (j = i - 1; j >= 1 && (files[names[j]] + 0 < files[x] + 0 || (files[names[j]] + 0 == files[x] + 0 && names[j] > x)); j--) names[j + 1] = names[j]
    names[j + 1] = x
  }
  rows = m
  for (i = 1; i <= n; i++) {
    p = order[i]
    if (p in owners) continue
    owners[p] = "sin-tema"
    has["sin-tema", p] = 1
    files["sin-tema"]++
    if (status[p] == "A") added["sin-tema"]++
    else if (status[p] == "D") deleted["sin-tema"]++
    else modified["sin-tema"]++
  }
  if (files["sin-tema"] > 0) {
    names[++rows] = "sin-tema"
    mfile = dir "/map-merges.txt"
    while ((getline line < mfile) > 0) {
      sep = ("sin-tema" in ncommits) ? " " : ""
      commits["sin-tema"] = commits["sin-tema"] sep line
      ncommits["sin-tema"]++
    }
    close(mfile)
  }
  for (i = 1; i <= rows; i++) if (files[names[i]] > 0) {
    valid[names[i]] = 1
    list = list (list == "" ? "" : ", ") "`" names[i] "`"
  }
  if (topic in valid) picked[++np] = topic
  else {
    k = split(topic, w, ",")
    for (i = 1; i <= k; i++) {
      x = w[i]
      gsub(/^ +| +$/, "", x)
      if (x != "" && !(x in named)) picked[++np] = x
      named[x] = 1
    }
  }
  delete named
  ok = (np > 0)
  for (i = 1; i <= np; i++) {
    named[picked[i]] = 1
    if (!(picked[i] in valid)) ok = 0
  }
  if (show != "export" && m < 2) print "fewer than two topics: the change is reviewed whole"
  if (show == "rows" && m >= 2) {
    bar = "\174"
    hdr = "@ Tema @ Commits @ Archivos @ Nuevos @ Modificados @ Borrados @ Compartidos @"
    rule = "@---@---@---@---@---@---@---@"
    fmt = "@ `%s` @ %d: %s @ %d @ %d @ %d @ %d @ %d @\n"
    gsub(/@/, bar, hdr)
    gsub(/@/, bar, rule)
    gsub(/@/, bar, fmt)
    print hdr
    print rule
    for (i = 1; i <= rows; i++) {
      t = names[i]
      c = commits[t]
      gsub(/[^ ]+/, "`&`", c)
      printf fmt, t, ncommits[t], c, files[t], added[t], modified[t], deleted[t], shared[t]
    }
  }
  if (show == "pick" && m >= 2 && !ok) print "no such topic; valid names: " list
  if (show == "pick" && m >= 2 && ok) {
    for (i = 1; i <= np; i++) {
      tl = tl (i > 1 ? ", " : "") "`" picked[i] "`"
      hl = hl (hl == "" || commits[picked[i]] == "" ? "" : " ") commits[picked[i]]
    }
    for (i = 1; i <= n; i++) {
      p = order[i]
      k = split(owners[p], o, " ")
      in_union = 0
      outside = 0
      for (j = 1; j <= k; j++) {
        if (o[j] in named) in_union = 1
        else outside = 1
      }
      if (in_union) { nfiles++; if (outside) nshared++ }
    }
    print "topics: " tl
    print "files: " nfiles + 0
    print "shared: " nshared + 0
    print "commits: " hl
    print "Reviso `" label "`, " (np > 1 ? "temas" : "tema") " " tl ": base `" base "` (`" from "`), head `" head "`, `" nfiles + 0 "` archivos del tema, `" nshared + 0 "` compartidos con otros temas."
  }
  if (show == "export") {
    printf "" > (dir "/topics.txt")
    for (i = 1; i <= n; i++) {
      p = order[i]
      k = split(owners[p], o, " ")
      others = ""
      in_union = 0
      for (j = 1; j <= k; j++) {
        if (o[j] in named) in_union = 1
        else others = others (others == "" ? "" : " ") o[j]
      }
      if (in_union) print p > (dir "/changed.txt")
      if (others != "") print p "\t" others > (dir "/topics.txt")
    }
  }
}
