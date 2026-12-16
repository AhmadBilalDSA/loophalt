- **MASS001 — JS/TS branch (fixes #1138)** — the Express/Mongoose
  shape #843 described now fires MASS001 (high, CWE-915):
  `new Model(req.body)`, `Model.create(req.body)` and
  `findByIdAndUpdate(id, req.body)` / `updateOne(filter, req.body)`
  (plus a plain `const data = req.body` alias and a `...req.body`
  spread). An allowlisted pick (`new User({ name: req.body.name })`,
  `_.pick(req.body, [...])`), a validated DTO, and commented-out or
  in-string code stay silent. `js` added to the registry entry and
  PINNED_MATRIX; JS fixtures extended and covered by selftest.
