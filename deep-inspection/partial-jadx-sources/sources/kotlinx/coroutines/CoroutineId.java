package kotlinx.coroutines;

import dn.n;
import gi.k;
import i4.e;
import kotlin.coroutines.AbstractCoroutineContextElement;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CoroutineId extends AbstractCoroutineContextElement implements ThreadContextElement<String> {
    public static final Key Key = new Key(null);

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final long f16620id;

    public static final class Key implements CoroutineContext.Key<CoroutineId> {
        private Key() {
        }

        public /* synthetic */ Key(f fVar) {
            this();
        }
    }

    public CoroutineId(long j10) {
        super(Key);
        this.f16620id = j10;
    }

    public static /* synthetic */ CoroutineId copy$default(CoroutineId coroutineId, long j10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            j10 = coroutineId.f16620id;
        }
        return coroutineId.copy(j10);
    }

    public final long component1() {
        return this.f16620id;
    }

    public final CoroutineId copy(long j10) {
        return new CoroutineId(j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof CoroutineId) && this.f16620id == ((CoroutineId) obj).f16620id;
    }

    public final long getId() {
        return this.f16620id;
    }

    public int hashCode() {
        return Long.hashCode(this.f16620id);
    }

    public String toString() {
        return e.j(new StringBuilder("CoroutineId("), this.f16620id, ')');
    }

    @Override // kotlinx.coroutines.ThreadContextElement
    public void restoreThreadContext(CoroutineContext coroutineContext, String str) {
        Thread.currentThread().setName(str);
    }

    @Override // kotlinx.coroutines.ThreadContextElement
    public String updateThreadContext(CoroutineContext coroutineContext) {
        String name;
        CoroutineName coroutineName = (CoroutineName) coroutineContext.get(CoroutineName.Key);
        if (coroutineName == null || (name = coroutineName.getName()) == null) {
            name = "coroutine";
        }
        Thread threadCurrentThread = Thread.currentThread();
        String name2 = threadCurrentThread.getName();
        int iT0 = n.t0(name2, " @", 6);
        if (iT0 < 0) {
            iT0 = name2.length();
        }
        StringBuilder sb2 = new StringBuilder(name.length() + iT0 + 10);
        String strSubstring = name2.substring(0, iT0);
        k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        sb2.append(strSubstring);
        sb2.append(" @");
        sb2.append(name);
        sb2.append('#');
        sb2.append(this.f16620id);
        String string = sb2.toString();
        k.l(string, "StringBuilder(capacity).…builderAction).toString()");
        threadCurrentThread.setName(string);
        return name2;
    }
}
