/// 两个集合是否相等，不看元素顺序。
bool sameSet<T>(Set<T> a, Set<T> b) => a.length == b.length && a.containsAll(b);

/// 集合的哈希值，与元素顺序无关。
int setHash<T>(Set<T> values) => Object.hashAllUnordered(values);
