package t8;

import android.os.Trace;
import com.android.systemui.shared.navigationbar.NavBarEvents;
import com.honeyspace.core.repository.t2;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22816e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ NavBarEvents f22817h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u f22818i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(NavBarEvents navBarEvents, u uVar, Continuation continuation) {
        super(2, continuation);
        this.f22817h = navBarEvents;
        this.f22818i = uVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f22817h, this.f22818i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22816e;
        try {
            if (i6 == 0) {
                uh.a.l0(obj);
                NavBarEvents navBarEvents = this.f22817h;
                if (navBarEvents != null) {
                    u uVar = this.f22818i;
                    Trace.beginSection("handleNavigationBarEvent");
                    t2 t2VarZ = uVar.Z();
                    TaskbarEvent.HandleNavigationBarEvent handleNavigationBarEvent = new TaskbarEvent.HandleNavigationBarEvent(navBarEvents);
                    this.f22816e = 1;
                    if (t2VarZ.a(handleNavigationBarEvent, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                return mm.n.f17980a;
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Trace.endSection();
            return mm.n.f17980a;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }
}
