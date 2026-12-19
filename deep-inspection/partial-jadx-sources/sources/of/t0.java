package of;

import android.content.Context;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19269e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(WorkspaceCellLayout workspaceCellLayout, Continuation continuation) {
        super(2, continuation);
        this.f19269e = workspaceCellLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f19269e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t0 t0Var = (t0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ArrayList<Integer> arrayList = new ArrayList<>();
        WorkspaceCellLayout workspaceCellLayout = this.f19269e;
        cn.f fVar = new cn.f(cn.m.z0(k9.a.B(workspaceCellLayout), jc.c0.J));
        while (fVar.hasNext()) {
            arrayList.addAll(((SpannableView) fVar.next()).getSmartSuggestionWidgetIds());
        }
        WidgetSizeUtil widgetSizeUtil = workspaceCellLayout.getWidgetSizeUtil();
        Context context = workspaceCellLayout.getContext();
        gi.k.l(context, "context");
        widgetSizeUtil.updateHotseatBundle(context, arrayList);
        return mm.n.f17980a;
    }
}
