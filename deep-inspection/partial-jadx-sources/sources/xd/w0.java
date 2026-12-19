package xd;

import android.widget.FrameLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f25593e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ x0 f25594h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f25595i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(boolean z2, x0 x0Var, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f25593e = z2;
        this.f25594h = x0Var;
        this.f25595i = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w0(this.f25593e, this.f25594h, this.f25595i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w0 w0Var = (w0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FrameLayout frameLayout;
        FrameLayout frameLayout2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f25593e;
        x0 x0Var = this.f25594h;
        if (z2 && (frameLayout2 = x0Var.f25603g) != null) {
            frameLayout2.setVisibility(4);
        }
        if (this.f25595i && (frameLayout = x0Var.f25604h) != null) {
            frameLayout.setVisibility(4);
        }
        return mm.n.f17980a;
    }
}
