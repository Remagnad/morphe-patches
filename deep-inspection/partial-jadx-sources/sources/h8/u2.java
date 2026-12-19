package h8;

import android.content.Context;
import android.view.Window;
import com.honeyspace.common.di.HoneySpaceComponentVersion;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class u2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f12865e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y2 f12866h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u2(y2 y2Var, Continuation continuation) {
        super(2, continuation);
        this.f12866h = y2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u2 u2Var = new u2(this.f12866h, continuation);
        u2Var.f12865e = obj;
        return u2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u2) create((HoneySpaceComponentVersion) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Context context;
        WeakReference weakReference;
        Window window;
        Context context2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HoneySpaceComponentVersion honeySpaceComponentVersion = (HoneySpaceComponentVersion) this.f12865e;
        y2 y2Var = this.f12866h;
        HoneySpaceComponentVersion honeySpaceComponentVersion2 = y2Var.f12909q;
        if (honeySpaceComponentVersion2 == null) {
            gi.k.Z("lastComponentVersion");
            throw null;
        }
        boolean zD = gi.k.d(honeySpaceComponentVersion2, honeySpaceComponentVersion);
        mm.n nVar = mm.n.f17980a;
        if (zD) {
            return nVar;
        }
        y2Var.f12909q = honeySpaceComponentVersion;
        y2Var.getClass();
        LogTagBuildersKt.info(y2Var, "rebuildSpace displayId=0");
        HashMap map = y2Var.f12911s;
        WeakReference weakReference2 = (WeakReference) map.get(0);
        if (weakReference2 != null && (context2 = (Context) weakReference2.get()) != null) {
            y2Var.getHoneySystemController(0).clear(context2);
            y2Var.e(0).clearWindowInfo(context2);
        }
        y2Var.f12914v.remove(0);
        y2Var.w.remove(0);
        y2Var.f12915x.remove(0);
        y2Var.f12913u.clear();
        WeakReference weakReference3 = (WeakReference) map.get(0);
        if (weakReference3 != null && (context = (Context) weakReference3.get()) != null && (weakReference = (WeakReference) y2Var.f12910r.get(0)) != null && (window = (Window) weakReference.get()) != null) {
            y2Var.f(0, context, window);
        }
        TaskbarController taskbarController = (TaskbarController) y2Var.f12916y.remove(0);
        if (taskbarController != null) {
            taskbarController.destroy();
            y2Var.getTaskBarController(0).initialize();
        }
        y2Var.B.put(0, BuildersKt__Builders_commonKt.launch$default(y2Var.f12902j, y2Var.f12903k, null, new v2(y2Var, 0, null), 2, null));
        return nVar;
    }
}
