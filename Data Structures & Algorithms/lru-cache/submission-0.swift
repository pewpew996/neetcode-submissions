class LRUCache {

    private let capacity: Int
    private var storage: [Int: CacheNode]
    private let head: CacheNode
    private let tail: CacheNode

    init(_ capacity: Int) {
        self.capacity = capacity
        self.storage = [:]
        head = CacheNode(key: 0, val: 0)
        tail = CacheNode(key: 0, val: 0)

        head.next = tail
        tail.prev = head
    }

    func get(_ key: Int) -> Int {
        if let node = storage[key] {

            removeNode(node: node)
            insertAtFront(head: head, node: node)
            return node.val
        }

        return -1
    }

    func put(_ key: Int, _ value: Int) {
        if let node = storage[key] {
            node.val = value
            removeNode(node: node)
            insertAtFront(head: head, node: node)
        } else {
            let node = CacheNode(key: key, val: value)
            storage[key] = node
            insertAtFront(head: head, node: node)
        }

        if storage.values.count > capacity {
            removeTail(tail: tail)
        }
    }

    private func insertAtFront(head: CacheNode, node: CacheNode) {
        head.next?.prev = node
        node.next = head.next
        
        node.prev = head
        head.next = node

    }

    private func removeTail(tail: CacheNode) {
        let tempNode = tail.prev

        tail.prev = tempNode?.prev
        tempNode?.prev?.next = tail

        tempNode?.prev = nil
        tempNode?.next = nil

        if let key = tempNode?.key {
            storage[key] = nil
        }
    }

    private func removeNode(node: CacheNode) {
        let nextNode = node.next
        node.prev?.next = nextNode
        nextNode?.prev = node.prev

        node.prev = nil
        node.next = nil
    }

    private final class CacheNode {
        let key: Int
        var val: Int
        weak var prev: CacheNode?
        var next: CacheNode?

        init(key: Int, val: Int, prev: CacheNode? = nil, next: CacheNode? = nil) {
            self.key = key
            self.val = val
            self.prev = prev
            self.next = next
        }
    }
}
