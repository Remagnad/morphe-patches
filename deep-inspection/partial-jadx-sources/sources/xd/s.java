package xd;

import android.widget.RelativeLayout;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25580e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25581h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ RelativeLayout.LayoutParams f25582i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ TaskbarView f25583j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(r0 r0Var, RelativeLayout.LayoutParams layoutParams, TaskbarView taskbarView, Continuation continuation) {
        super(2, continuation);
        this.f25581h = r0Var;
        this.f25582i = layoutParams;
        this.f25583j = taskbarView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f25581h, this.f25582i, this.f25583j, continuation);
        sVar.f25580e = ((Number) obj).intValue();
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f25580e;
        r0 r0Var = this.f25581h;
        boolean zBooleanValue = ((Boolean) r0Var.l().Z.getValue()).booleanValue();
        mm.n nVar = mm.n.f17980a;
        if (!zBooleanValue) {
            return nVar;
        }
        RelativeLayout.LayoutParams layoutParams = this.f25582i;
        layoutParams.height = i6;
        layoutParams.topMargin = ((int) (i6 * 1.3f)) - i6;
        int iA = r0.a(r0Var);
        TaskbarController taskbarController = r0Var.f25567m;
        TaskbarView taskbarView = r0Var.C;
        if (taskbarView == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        taskbarController.updateTaskbarState(iA, taskbarView.f7230i);
        yd.c cVar = r0Var.L;
        if (cVar != null) {
            cVar.b();
        }
        this.f25583j.setTranslationY(iA);
        return nVar;
    }
}
