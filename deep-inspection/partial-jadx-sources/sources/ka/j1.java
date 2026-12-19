package ka;

import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16284e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16285h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16285h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j1 j1Var = new j1(this.f16285h, continuation);
        j1Var.f16284e = obj;
        return j1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j1) create((String) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f16284e;
        y1 y1Var = this.f16285h;
        boolean zD = gi.k.d(y1Var.h().f6667l1, str);
        mm.n nVar = mm.n.f17980a;
        if (zD) {
            return nVar;
        }
        ApplistViewModel applistViewModelH = y1Var.h();
        applistViewModelH.getClass();
        gi.k.m(str, "<set-?>");
        applistViewModelH.f6667l1 = str;
        if (!((Boolean) y1Var.h().G.getValue()).booleanValue()) {
            if (gi.k.d(str, PreferenceDataSource.SortType.CUSTOM_GRID.name())) {
                y1Var.p(300L, new d1(y1Var, 1));
            } else if (gi.k.d(str, PreferenceDataSource.SortType.ALPHABETIC_GRID.name())) {
                y1Var.p(300L, new d1(y1Var, 2));
            }
        }
        return nVar;
    }
}
