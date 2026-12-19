package pf;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20083e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LauncherActivityInfo f20084h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20085i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(LauncherActivityInfo launcherActivityInfo, WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20084h = launcherActivityInfo;
        this.f20085i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g1(this.f20084h, this.f20085i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20083e;
        if (i6 == 0) {
            uh.a.l0(obj);
            LauncherActivityInfo launcherActivityInfo = this.f20084h;
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "it.componentName");
            UserHandle user = launcherActivityInfo.getUser();
            gi.k.l(user, "it.user");
            ComponentKey componentKey = new ComponentKey(componentName, user);
            this.f20083e = 1;
            if (WorkspaceViewModel.b(this.f20085i, launcherActivityInfo, componentKey, this) == coroutine_suspended) {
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
