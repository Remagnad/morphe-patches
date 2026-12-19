package hb;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13122e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13123h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f13124i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13124i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n nVar = new n(this.f13124i, continuation);
        nVar.f13123h = obj;
        return nVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((LauncherActivityInfo) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13122e;
        if (i6 == 0) {
            uh.a.l0(obj);
            LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) this.f13123h;
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "activityInfo.componentName");
            UserHandle user = launcherActivityInfo.getUser();
            gi.k.l(user, "activityInfo.user");
            ComponentKey componentKey = new ComponentKey(componentName, user);
            this.f13122e = 1;
            if (i0.b(this.f13124i, componentKey, this) == coroutine_suspended) {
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
