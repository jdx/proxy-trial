//! Greetings for `proxy-trial`.

/// Greet someone, or the world if the name is blank.
///
/// ```
/// assert_eq!(proxy_trial_core::greeting("oak"), "Hello, oak!");
/// ```
pub fn greeting(name: &str) -> String {
    // "oak!" shouldn't be greeted with two exclamation marks.
    let name = name
        .trim()
        .trim_end_matches(|c: char| c == '!' || c.is_whitespace());
    let name = name.split_whitespace().collect::<Vec<_>>().join(" ");
    let name = if name.is_empty() { "world" } else { &name };
    format!("Hello, {name}!")
}

/// Say goodbye to someone.
///
/// ```
/// assert_eq!(proxy_trial_core::farewell("oak"), "Goodbye, oak!");
/// ```
pub fn farewell(name: &str) -> String {
    greeting(name).replacen("Hello", "Goodbye", 1)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn greets_by_name() {
        assert_eq!(greeting(" oak "), "Hello, oak!");
    }

    #[test]
    fn greets_with_single_spaces() {
        assert_eq!(greeting("red   oak"), "Hello, red oak!");
    }

    #[test]
    fn keeps_one_exclamation_mark() {
        assert_eq!(greeting("oak!"), "Hello, oak!");
        assert_eq!(greeting("oak ! !"), "Hello, oak!");
    }

    #[test]
    fn greets_the_world_without_a_name() {
        assert_eq!(greeting("  "), "Hello, world!");
    }
}
