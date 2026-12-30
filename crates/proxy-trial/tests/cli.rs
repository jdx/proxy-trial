use std::process::{Command, Output};

fn run(args: &[&str]) -> Output {
    Command::new(env!("CARGO_BIN_EXE_proxy-trial"))
        .args(args)
        .output()
        .unwrap()
}

fn stdout(args: &[&str]) -> String {
    let output = run(args);
    assert!(output.status.success(), "{output:?}");
    String::from_utf8(output.stdout).unwrap()
}

#[test]
fn says_hello() {
    assert_eq!(stdout(&["hello"]).trim(), "Hello, world!");
    assert_eq!(stdout(&["hello", "oak"]).trim(), "Hello, oak!");
}

#[test]
fn reports_the_version_of_the_package() {
    assert!(stdout(&["--version"]).contains(env!("CARGO_PKG_VERSION")));
}

#[test]
fn writes_completions() {
    for shell in ["bash", "zsh", "fish", "powershell"] {
        assert!(stdout(&["completion", shell]).contains("proxy-trial"));
    }
    assert!(!run(&["completion", "nosuchshell"]).status.success());
}
