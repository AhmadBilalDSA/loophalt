- **DESER001 extended to torch.load / joblib.load / numpy.load (fixes #479)** —
  `torch.load()` and `joblib.load()` on a non-constant path, and
  `numpy.load()` / `np.load()` with `allow_pickle=True` (including
  multi-line calls), now fire DESER001 (high). A literal path stays
  silent, as does `numpy.load()` with `allow_pickle=False` (or unset)
  and `torch.jit.load()` (TorchScript, not pickle). Fixtures
  `deser_torch_vuln.py` / `deser_torch_clean.py` added and covered by
  selftest.
