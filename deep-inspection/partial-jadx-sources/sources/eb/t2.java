package eb;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.utils.AccessibilityUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ w2 f9567e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f9568h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AccessibilityUtils f9569i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t2(w2 w2Var, Context context, AccessibilityUtils accessibilityUtils, Continuation continuation) {
        super(2, continuation);
        this.f9567e = w2Var;
        this.f9568h = context;
        this.f9569i = accessibilityUtils;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t2(this.f9567e, this.f9568h, this.f9569i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t2 t2Var = (t2) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        w2 w2Var = this.f9567e;
        if (w2Var.i()) {
            hb.i0 i0Var = w2Var.f9615j;
            if (i0Var == null) {
                gi.k.Z("folderViewModel");
                throw null;
            }
            if (i0Var.e0()) {
                w2Var.e(this.f9568h, this.f9569i, false);
            }
        }
        return mm.n.f17980a;
    }
}
