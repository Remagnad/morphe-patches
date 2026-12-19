package eb;

import android.content.Context;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9360e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ cb.n f9361h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f9362i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(o0 o0Var, cb.n nVar, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f9360e = o0Var;
        this.f9361h = nVar;
        this.f9362i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f9360e, this.f9361h, this.f9362i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o0 o0Var = this.f9360e;
        d4 d4Var = o0Var.f9504o;
        if (d4Var == null) {
            gi.k.Z("previewIconApplier");
            throw null;
        }
        Context context = o0Var.getContext();
        int iconSize = o0Var.n().S().getIconSize();
        cb.n nVar = this.f9361h;
        d4Var.a(context, nVar, iconSize);
        return o0Var.i(nVar, this.f9362i);
    }
}
