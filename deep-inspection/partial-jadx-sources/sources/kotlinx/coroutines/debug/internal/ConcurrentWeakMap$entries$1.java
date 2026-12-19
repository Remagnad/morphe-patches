package kotlinx.coroutines.debug.internal;

import java.util.Map;
import kotlin.jvm.internal.k;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class ConcurrentWeakMap$entries$1 extends k implements e {
    public static final ConcurrentWeakMap$entries$1 INSTANCE = new ConcurrentWeakMap$entries$1();

    public ConcurrentWeakMap$entries$1() {
        super(2);
    }

    @Override // um.e
    public final Map.Entry<K, V> invoke(K k10, V v2) {
        return new ConcurrentWeakMap.Entry(k10, v2);
    }
}
