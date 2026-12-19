package jc;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15189e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15190h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15191i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15191i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b0 b0Var = new b0(this.f15191i, continuation);
        b0Var.f15190h = obj;
        return b0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15189e;
        if (i6 == 0) {
            uh.a.l0(obj);
            LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) this.f15190h;
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "activityInfo.componentName");
            UserHandle user = launcherActivityInfo.getUser();
            gi.k.l(user, "activityInfo.user");
            ComponentKey componentKey = new ComponentKey(componentName, user);
            HotseatViewModel hotseatViewModel = this.f15191i;
            LogTagBuildersKt.info(hotseatViewModel, "Package changed [ADDED] : " + componentKey);
            this.f15189e = 1;
            if (HotseatViewModel.e(hotseatViewModel, componentKey, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
