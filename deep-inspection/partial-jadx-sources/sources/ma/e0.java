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
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f17590e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17591h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17592i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17593j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(ApplistViewModel applistViewModel, Continuation continuation) {
        super(2, continuation);
        this.f17593j = applistViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f17593j, continuation);
        e0Var.f17592i = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e0) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0093  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ComponentKey componentKey;
        ComponentKey componentKey2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17591h;
        ApplistViewModel applistViewModel = this.f17593j;
        if (i6 != 0) {
            if (i6 == 1) {
                componentKey = (ComponentKey) this.f17592i;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                applistViewModel = this.f17590e;
                componentKey2 = (ComponentKey) this.f17592i;
                uh.a.l0(obj);
            }
            if (applistViewModel.B()) {
                applistViewModel.D0(true);
            }
            componentKey = componentKey2;
            applistViewModel.P(componentKey);
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) this.f17592i;
        ComponentName componentName = launcherActivityInfo.getComponentName();
        gi.k.l(componentName, "activityInfo.componentName");
        UserHandle user = launcherActivityInfo.getUser();
        gi.k.l(user, "activityInfo.user");
        componentKey = new ComponentKey(componentName, user);
        LogTagBuildersKt.info(applistViewModel, "Package changed [ADDED] : " + componentKey);
        ia.a aVar = applistViewModel.f6654h;
        this.f17592i = componentKey;
        this.f17591h = 1;
        obj = ((fa.q) aVar).l(componentKey, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        ha.c cVar = (ha.c) obj;
        applistViewModel.o(cVar, true);
        if (ApplistViewModel.X(cVar.f12930e)) {
            String packageName = cVar.f12930e.getComponent().getPackageName();
            this.f17592i = componentKey;
            this.f17590e = applistViewModel;
            this.f17591h = 2;
            if (applistViewModel.p(packageName, cVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            componentKey2 = componentKey;
            if (applistViewModel.B()) {
                applistViewModel.D0(true);
            }
            componentKey = componentKey2;
        }
        applistViewModel.P(componentKey);
        return mm.n.f17980a;
    }
}
