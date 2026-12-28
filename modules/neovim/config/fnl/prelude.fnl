(fn _G.assoc [t k v]
  (let [result (collect [k v (pairs t)] k v)]
    (tset result k v)
    result))
