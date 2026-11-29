#![doc = include_str!("../README.md")]
#![deny(missing_docs, non_ascii_idents, non_camel_case_types, non_snake_case)]
#![warn(clippy::all, clippy::pedantic)]

/// A built-in `sf2` binary.
pub const TIMGM6MB: &[u8] = include_bytes!("../assets/TimGM6mb.sf2");
