///|
/// A rebinding of the builtin Map.
/// 
/// This is needed because the method `op_get` of `@builtin.Map` has been deprecated,
/// and I hope to avoid breaking changes.
/// 
/// When the change to builtin Map is made, this file will be made redundant.
pub struct Map[K, V](@builtin.Map[K, V])

///|
pub fn[K : Eq + Hash, V] Map::new() -> Map[K, V] {
  return {}
}

///|
pub fn[K : Eq + Hash, V] Map::from_array(x : Array[(K, V)]) -> Map[K, V] {
  return @builtin.Map::from_array(x)
}

///|
pub fn[K : Eq + Hash, V] Map::op_set(self : Map[K, V], x : K, y : V) -> Unit {
  self.0.op_set(x, y)
}

///|
pub fn[K : Eq + Hash, V] Map::op_get(self : Map[K, V], x : K) -> V {
  self.0.get(x).unwrap()
}

///|
pub fn[K : Eq + Hash, V] Map::get(self : Map[K, V], x : K) -> V? {
  self.0.get(x)
}

///|
pub fn[K : Eq + Hash, V] Map::remove(self : Map[K, V], x : K) -> Unit {
  self.0.remove(x)
}

///|
pub fn[K, V] Map::size(self : Map[K, V]) -> Int {
  self.0.length()
}

///|
pub fn[K, V] Map::to_array(self : Map[K, V]) -> Array[(K, V)] {
  self.0.to_array()
}

///|
pub fn[K, V] Map::iter(self : Map[K, V]) -> Iter[(K, V)] {
  self.0.iter()
}

///|
pub fn[K, V] Map::keys(self : Map[K, V]) -> Array[K] {
  self.to_array().map(fn(x) { x.0 })
}

///|
pub fn[K, V] Map::values(self : Map[K, V]) -> Array[V] {
  self.to_array().map(fn(x) { x.1 })
}

///|
pub fn[K : Eq + Hash, V] Map::contains(self : Map[K, V], k : K) -> Bool {
  self.0.contains(k)
}

///|
pub fn[K : Eq + Hash, V] Map::clone(self : Map[K, V]) -> Map[K, V] {
  Map::from_array(self.0.to_array())
}
