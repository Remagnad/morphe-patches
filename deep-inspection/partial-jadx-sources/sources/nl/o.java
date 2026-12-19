package nl;

import android.graphics.Canvas;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import of.f1;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f18296e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Canvas f18297h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(View view, Canvas canvas, Continuation continuation) {
        super(2, continuation);
        this.f18296e = view;
        this.f18297h = canvas;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f18296e, this.f18297h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        WorkspaceFastRecyclerView workspaceFastRecyclerView;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        View view = this.f18296e;
        FrameLayout frameLayout = view instanceof FrameLayout ? (FrameLayout) view : null;
        if (frameLayout != null && (workspaceFastRecyclerView = (WorkspaceFastRecyclerView) cn.m.D0(cn.m.z0(k9.a.H(frameLayout), f1.G))) != null) {
            workspaceFastRecyclerView.p();
        }
        view.draw(this.f18297h);
        return mm.n.f17980a;
    }
}
