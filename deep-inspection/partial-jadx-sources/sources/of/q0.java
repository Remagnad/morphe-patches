package of;

import android.content.Context;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19226e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f19227h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f19228i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f19229j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f19230k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(WorkspaceCellLayout workspaceCellLayout, int i6, Context context, int i10, int i11, Continuation continuation) {
        super(2, continuation);
        this.f19226e = workspaceCellLayout;
        this.f19227h = i6;
        this.f19228i = context;
        this.f19229j = i10;
        this.f19230k = i11;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q0(this.f19226e, this.f19227h, this.f19228i, this.f19229j, this.f19230k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q0 q0Var = (q0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19226e.getWidgetSizeUtil().updateWidgetSizeRanges(this.f19227h, this.f19228i, this.f19229j, this.f19230k, (496 & 16) != 0 ? WidgetSizeUtil.Companion.getEMPTY_SIZE() : null, (496 & 32) != 0 ? Boolean.FALSE : null, (496 & 64) != 0 ? Boolean.FALSE : null, (496 & 128) != 0 ? Boolean.FALSE : null, (496 & 256) != 0 ? null : null);
        return mm.n.f17980a;
    }
}
