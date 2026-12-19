package xb;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25391h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25391h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w wVar = new w(this.f25391h, continuation);
        wVar.f25390e = obj;
        return wVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w wVar = (w) create((Point) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        wVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Point point = (Point) this.f25390e;
        HomeGridViewModel homeGridViewModel = (HomeGridViewModel) this.f25391h.f25367v.getValue();
        homeGridViewModel.getClass();
        gi.k.m(point, "targetGrid");
        LogTagBuildersKt.info(homeGridViewModel, "update to " + point);
        homeGridViewModel.f6929n.setValue(homeGridViewModel.b(point.x, point.y));
        return mm.n.f17980a;
    }
}
