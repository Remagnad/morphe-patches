package ka;

import android.content.Intent;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f16287e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16287e = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f16287e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Monetize monetize;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        y1 y1Var = this.f16287e;
        ApplistViewModel applistViewModelH = y1Var.h();
        if (gi.k.d(applistViewModelH != null ? applistViewModelH.f6695v0 : null, AppScreen.Normal.INSTANCE) && y1Var.h().U0 && (monetize = y1Var.f16418p.f15162j) != null) {
            monetize.onVisibilityChanged(false);
        }
        return mm.n.f17980a;
    }
}
