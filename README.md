# rspec-rails view example on Rails main

[Commitkin](https://www.commitkin.com) demo for Rails and rspec-rails maintainers. This repository runs [the original view hook example](https://github.com/rspec/rspec-rails/blob/1fc6126ea2fa5c39e2a3d33b31d36a5dc2f960b8/spec/rspec/rails/example/view_example_group_spec.rb#L243-L259) against [packaged Action View](https://github.com/commitkin/demo-actionview-rspec-rails). This independent replay covers one example from [the August 25 report](https://github.com/rspec/rspec-rails/pull/2915) on Rails main. It makes no claim about released Rails versions, the rest of the CI job or upstream endorsement.

## Inputs

* The library and complete view spec come from rspec-rails 1fc6126ea2fa5c39e2a3d33b31d36a5dc2f960b8 (8.1.0.pre). The focused helper keeps the original sandbox and reporter. We omitted ammeter and unrelated generator and database support. The path gemspecs for RSpec and rspec-rails enumerate files with Dir instead of Git for extracted archives.
* [RSpec bba959b0a2ec](https://github.com/rspec/rspec/commit/bba959b0a2ec3226a12ef84de2fa39755af06cad) matches the support path in the report. We vendored core, expectations, mocks and support. This is a reconstructed Linux lockfile with Minitest 5 and the dependencies needed for this example. The [original CI job](https://github.com/rspec/rspec-rails/actions/runs/32581938937/job/97059449323) used Ruby 3.4 and Rails main.
* Action Pack, Active Support and Railties stay at Rails 3e46bf2f10645bd83770b4fadf327757064d2df2. Their library trees, gemspecs and version file are vendored. Preparation uses the same parent for Action View. Commitkin replaces only actionview with the freshly packaged parent or proposal (fd5ffed45bb2b1e4cab5e39910e07d851e90deb1). All four gems retain 8.2.0.alpha.
* The workflow pins ruby:3.4.8-bookworm@sha256:414d93f64867bcb587aefa61cb77141a2464f0bb9cff30a05044c6341c0a9450 for Linux amd64. The provenance helper checks the runtime paths, hashes the library trees and records the spec, source and lockfile digests. It requires Commitkin’s fresh install directory.

## Command

```sh
bundle exec rspec spec/rspec/rails/example/view_example_group_spec.rb:243 --seed 2915 --format documentation
```

For the separate control, keep the candidate gem and apply only [the library line in 8c0f4f5ef6b1](https://github.com/rspec/rspec-rails/commit/8c0f4f5ef6b11518e2bbf35a73a9e09c543c0c8f) to lib/rspec/rails/example/view_example_group.rb. The original example stays unchanged.
