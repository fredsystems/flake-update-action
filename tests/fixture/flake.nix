{
  description = "Fixture for flake-update-action's integration test (CI dry run)";

  # Pinned to old revisions in flake.lock; CI updates them with the action in
  # dry-run mode and checks the outputs. Not flakes, so nothing is evaluated.
  inputs = {
    compare-commits-action = {
      url = "github:fredsystems/compare-commits-action";
      flake = false;
    };
    flake-dep-info-action = {
      url = "github:fredsystems/flake-dep-info-action";
      flake = false;
    };
  };

  outputs = _: { };
}
