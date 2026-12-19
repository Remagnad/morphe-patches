package ma;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17577e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17578h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17579i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17580j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17580j = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d0 d0Var = new d0(this.f17580j, continuation);
        d0Var.f17579i = obj;
        return d0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x00a5  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ComponentKey componentKey;
        ComponentKey componentKey2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17578h;
        ApplistViewModel applistViewModel = this.f17580j;
        if (i6 != 0) {
            if (i6 == 1) {
                componentKey = (ComponentKey) this.f17579i;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                applistViewModel = this.f17577e;
                componentKey2 = (ComponentKey) this.f17579i;
                uh.a.l0(obj);
            }
            componentKey = componentKey2;
            if (applistViewModel.B()) {
                applistViewModel.D0(true);
            }
            applistViewModel.P(componentKey);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) this.f17579i;
        ComponentName componentName = launcherActivityInfo.getComponentName();
        gi.k.l(componentName, "it.componentName");
        UserHandle user = launcherActivityInfo.getUser();
        gi.k.l(user, "it.user");
        componentKey = new ComponentKey(componentName, user);
        LogTagBuildersKt.info(applistViewModel, "Package added : " + componentKey);
        ia.a aVar = applistViewModel.f6654h;
        this.f17579i = componentKey;
        this.f17578h = 1;
        obj = ((fa.q) aVar).l(componentKey, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        ha.c cVar = (ha.c) obj;
        applistViewModel.o(cVar, true);
        if (ApplistViewModel.X(cVar.f12930e)) {
            String packageName = cVar.f12930e.getComponent().getPackageName();
            this.f17579i = componentKey;
            this.f17577e = applistViewModel;
            this.f17578h = 2;
            if (applistViewModel.p(packageName, cVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            componentKey2 = componentKey;
            componentKey = componentKey2;
        } else if ((!applistViewModel.E.isEmpty()) && !applistViewModel.L0) {
            applistViewModel.B0();
        }
        if (applistViewModel.B()) {
            applistViewModel.D0(true);
        }
        applistViewModel.P(componentKey);
        return mm.n.f17980a;
    }
}
