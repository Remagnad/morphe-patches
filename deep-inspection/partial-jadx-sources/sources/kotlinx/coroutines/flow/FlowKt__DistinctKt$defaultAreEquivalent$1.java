package kotlinx.coroutines.flow;

import kotlin.jvm.internal.k;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class FlowKt__DistinctKt$defaultAreEquivalent$1 extends k implements e {
    public static final FlowKt__DistinctKt$defaultAreEquivalent$1 INSTANCE = new FlowKt__DistinctKt$defaultAreEquivalent$1();

    public FlowKt__DistinctKt$defaultAreEquivalent$1() {
        super(2);
    }

    @Override // um.e
    public final Boolean invoke(Object obj, Object obj2) {
        return Boolean.valueOf(gi.k.d(obj, obj2));
    }
}
