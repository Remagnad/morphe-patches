package kotlinx.coroutines;

import gi.k;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class CompletedWithCancellation {
    public final c onCancellation;
    public final Object result;

    public CompletedWithCancellation(Object obj, c cVar) {
        this.result = obj;
        this.onCancellation = cVar;
    }

    public static /* synthetic */ CompletedWithCancellation copy$default(CompletedWithCancellation completedWithCancellation, Object obj, c cVar, int i6, Object obj2) {
        if ((i6 & 1) != 0) {
            obj = completedWithCancellation.result;
        }
        if ((i6 & 2) != 0) {
            cVar = completedWithCancellation.onCancellation;
        }
        return completedWithCancellation.copy(obj, cVar);
    }

    public final Object component1() {
        return this.result;
    }

    public final c component2() {
        return this.onCancellation;
    }

    public final CompletedWithCancellation copy(Object obj, c cVar) {
        return new CompletedWithCancellation(obj, cVar);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CompletedWithCancellation)) {
            return false;
        }
        CompletedWithCancellation completedWithCancellation = (CompletedWithCancellation) obj;
        return k.d(this.result, completedWithCancellation.result) && k.d(this.onCancellation, completedWithCancellation.onCancellation);
    }

    public int hashCode() {
        Object obj = this.result;
        return this.onCancellation.hashCode() + ((obj == null ? 0 : obj.hashCode()) * 31);
    }

    public String toString() {
        return "CompletedWithCancellation(result=" + this.result + ", onCancellation=" + this.onCancellation + ')';
    }
}
