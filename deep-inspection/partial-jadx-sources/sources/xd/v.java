package xd;

import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25588e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25589h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25589h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f25589h, continuation);
        vVar.f25588e = ((Number) obj).intValue();
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v vVar = (v) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        vVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f25588e;
        NavigationBarButtonsLayout navigationBarButtonsLayout = this.f25589h.F;
        if (navigationBarButtonsLayout == null) {
            gi.k.Z("navigationBarButtonsLayout");
            throw null;
        }
        navigationBarButtonsLayout.f7181n = i6 == 0;
        navigationBarButtonsLayout.f();
        return mm.n.f17980a;
    }
}
