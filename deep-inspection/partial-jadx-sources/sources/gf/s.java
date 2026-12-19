package gf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f12196e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f12197h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a0 f12198i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(WidgetListViewModel widgetListViewModel, a0 a0Var, Continuation continuation) {
        super(2, continuation);
        this.f12197h = widgetListViewModel;
        this.f12198i = a0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f12197h, this.f12198i, continuation);
        sVar.f12196e = ((Boolean) obj).booleanValue();
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s sVar = (s) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        sVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f12196e;
        WidgetListViewModel widgetListViewModel = this.f12197h;
        LogTagBuildersKt.info(widgetListViewModel, "loading ? " + z2);
        if (!z2) {
            ArrayList arrayList = (ArrayList) widgetListViewModel.w.getValue();
            a0 a0Var = this.f12198i;
            if (arrayList != null) {
                a0Var.a(arrayList);
            }
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(a0Var.getHoneyScreenManager(), a0Var.c().f7433n, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
        }
        return mm.n.f17980a;
    }
}
