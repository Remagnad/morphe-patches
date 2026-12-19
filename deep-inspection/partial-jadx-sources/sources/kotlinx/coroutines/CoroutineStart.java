package kotlinx.coroutines;

import androidx.fragment.app.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.ContinuationKt;
import kotlinx.coroutines.intrinsics.CancellableKt;
import kotlinx.coroutines.intrinsics.UndispatchedKt;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public enum CoroutineStart {
    DEFAULT,
    LAZY,
    ATOMIC,
    UNDISPATCHED;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[CoroutineStart.values().length];
            iArr[CoroutineStart.DEFAULT.ordinal()] = 1;
            iArr[CoroutineStart.ATOMIC.ordinal()] = 2;
            iArr[CoroutineStart.UNDISPATCHED.ordinal()] = 3;
            iArr[CoroutineStart.LAZY.ordinal()] = 4;
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static /* synthetic */ void isLazy$annotations() {
    }

    public final <T> void invoke(c cVar, Continuation<? super T> continuation) throws Throwable {
        int i6 = WhenMappings.$EnumSwitchMapping$0[ordinal()];
        if (i6 == 1) {
            CancellableKt.startCoroutineCancellable(cVar, continuation);
            return;
        }
        if (i6 == 2) {
            ContinuationKt.startCoroutine(cVar, continuation);
        } else if (i6 == 3) {
            UndispatchedKt.startCoroutineUndispatched(cVar, continuation);
        } else if (i6 != 4) {
            throw new y();
        }
    }

    public final boolean isLazy() {
        return this == LAZY;
    }

    public final <R, T> void invoke(e eVar, R r10, Continuation<? super T> continuation) throws Throwable {
        int i6 = WhenMappings.$EnumSwitchMapping$0[ordinal()];
        if (i6 == 1) {
            CancellableKt.startCoroutineCancellable$default(eVar, r10, continuation, null, 4, null);
            return;
        }
        if (i6 == 2) {
            ContinuationKt.startCoroutine(eVar, r10, continuation);
        } else if (i6 == 3) {
            UndispatchedKt.startCoroutineUndispatched(eVar, r10, continuation);
        } else if (i6 != 4) {
            throw new y();
        }
    }
}
