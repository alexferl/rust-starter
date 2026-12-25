use fake::Fake;
use fake::faker::name::en::Name;

/// Returns a greeting for a random name.
pub fn hello() -> String {
    let name: String = Name().fake();
    format!("Hello, {name}!")
}
