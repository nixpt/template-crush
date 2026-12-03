# template

Pure-Crush lightweight template engine (zero capabilities): {{var}}, dotted paths, {{{raw}}}, HTML escaping, {{#if}}...{{else}}...{{/if}}, and {{#each}} loops.

## Use

Add it to your `capsule.toml`:

```toml
[[dependencies]]
name = "template"
git  = "https://github.com/nixpt/template-crush"
tag  = "v0.1.0"
```

then `import template` in your program. The library needs no capabilities unless its
`capsule.toml` says otherwise.

## Tests

The tests are in `tests/`; run them with `crush run` (see the files there).

Part of the Crush capsule libraries, listed in the [capsules](https://github.com/nixpt/capsules) index.

## License

Licensed under either of [MIT](LICENSE-MIT) or [Apache License 2.0](LICENSE-APACHE) at
your option.
