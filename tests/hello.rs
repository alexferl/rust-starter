use std::process::Command;

use rust_starter::hello;

#[test]
fn hello_greets_a_random_name() {
    let greeting = hello();
    let name = greeting
        .strip_prefix("Hello, ")
        .and_then(|rest| rest.strip_suffix('!'))
        .expect("greeting is formatted as a hello");

    assert!(!name.is_empty());
}

#[test]
fn app_prints_a_greeting() {
    let output = Command::new(env!("CARGO_BIN_EXE_app"))
        .output()
        .expect("app should run");

    assert!(output.status.success());

    let stdout = String::from_utf8(output.stdout).expect("stdout should be valid UTF-8");
    assert!(stdout.starts_with("Hello, "));
    assert!(stdout.ends_with("!\n"));
}
