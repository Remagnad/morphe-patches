package kotlinx.coroutines;

import gi.k;
import kotlin.jvm.internal.f;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class CompletedContinuation {
    public final Throwable cancelCause;
    public final CancelHandler cancelHandler;
    public final Object idempotentResume;
    public final c onCancellation;
    public final Object result;

    public CompletedContinuation(Object obj, CancelHandler cancelHandler, c cVar, Object obj2, Throwable th2) {
        this.result = obj;
        this.cancelHandler = cancelHandler;
        this.onCancellation = cVar;
        this.idempotentResume = obj2;
        this.cancelCause = th2;
    }

    public static /* synthetic */ CompletedContinuation copy$default(CompletedContinuation completedContinuation, Object obj, CancelHandler cancelHandler, c cVar, Object obj2, Throwable th2, int i6, Object obj3) {
        if ((i6 & 1) != 0) {
            obj = completedContinuation.result;
        }
        if ((i6 & 2) != 0) {
            cancelHandler = completedContinuation.cancelHandler;
        }
        CancelHandler cancelHandler2 = cancelHandler;
        if ((i6 & 4) != 0) {
            cVar = completedContinuation.onCancellation;
        }
        c cVar2 = cVar;
        if ((i6 & 8) != 0) {
            obj2 = completedContinuation.idempotentResume;
        }
        Object obj4 = obj2;
        if ((i6 & 16) != 0) {
            th2 = completedContinuation.cancelCause;
        }
        return completedContinuation.copy(obj, cancelHandler2, cVar2, obj4, th2);
    }

    public final Object component1() {
        return this.result;
    }

    public final CancelHandler component2() {
        return this.cancelHandler;
    }

    public final c component3() {
        return this.onCancellation;
    }

    public final Object component4() {
        return this.idempotentResume;
    }

    public final Throwable component5() {
        return this.cancelCause;
    }

    public final CompletedContinuation copy(Object obj, CancelHandler cancelHandler, c cVar, Object obj2, Throwable th2) {
        return new CompletedContinuation(obj, cancelHandler, cVar, obj2, th2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CompletedContinuation)) {
            return false;
        }
        CompletedContinuation completedContinuation = (CompletedContinuation) obj;
        return k.d(this.result, completedContinuation.result) && k.d(this.cancelHandler, completedContinuation.cancelHandler) && k.d(this.onCancellation, completedContinuation.onCancellation) && k.d(this.idempotentResume, completedContinuation.idempotentResume) && k.d(this.cancelCause, completedContinuation.cancelCause);
    }

    public final boolean getCancelled() {
        return this.cancelCause != null;
    }

    public int hashCode() {
        Object obj = this.result;
        int iHashCode = (obj == null ? 0 : obj.hashCode()) * 31;
        CancelHandler cancelHandler = this.cancelHandler;
        int iHashCode2 = (iHashCode + (cancelHandler == null ? 0 : cancelHandler.hashCode())) * 31;
        c cVar = this.onCancellation;
        int iHashCode3 = (iHashCode2 + (cVar == null ? 0 : cVar.hashCode())) * 31;
        Object obj2 = this.idempotentResume;
        int iHashCode4 = (iHashCode3 + (obj2 == null ? 0 : obj2.hashCode())) * 31;
        Throwable th2 = this.cancelCause;
        return iHashCode4 + (th2 != null ? th2.hashCode() : 0);
    }

    public final void invokeHandlers(CancellableContinuationImpl<?> cancellableContinuationImpl, Throwable th2) {
        CancelHandler cancelHandler = this.cancelHandler;
        if (cancelHandler != null) {
            cancellableContinuationImpl.callCancelHandler(cancelHandler, th2);
        }
        c cVar = this.onCancellation;
        if (cVar != null) {
            cancellableContinuationImpl.callOnCancellation(cVar, th2);
        }
    }

    public String toString() {
        return "CompletedContinuation(result=" + this.result + ", cancelHandler=" + this.cancelHandler + ", onCancellation=" + this.onCancellation + ", idempotentResume=" + this.idempotentResume + ", cancelCause=" + this.cancelCause + ')';
    }

    public /* synthetic */ CompletedContinuation(Object obj, CancelHandler cancelHandler, c cVar, Object obj2, Throwable th2, int i6, f fVar) {
        this(obj, (i6 & 2) != 0 ? null : cancelHandler, (i6 & 4) != 0 ? null : cVar, (i6 & 8) != 0 ? null : obj2, (i6 & 16) != 0 ? null : th2);
    }
}
