package xd;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f25505e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25506h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25506h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h0 h0Var = new h0(this.f25506h, continuation);
        h0Var.f25505e = ((Boolean) obj).booleanValue();
        return h0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h0 h0Var = (h0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f25505e;
        r0 r0Var = this.f25506h;
        ImageView imageView = r0Var.E;
        if (imageView == null) {
            gi.k.Z("allAppsButton");
            throw null;
        }
        boolean z3 = !z2;
        imageView.setEnabled(z3);
        TaskbarView taskbarView = r0Var.C;
        if (taskbarView == null) {
            gi.k.Z("taskbarContainer");
            throw null;
        }
        taskbarView.setEnabled(z3);
        x0 x0Var = r0Var.f25568n;
        FrameLayout frameLayout = x0Var.f25603g;
        if (frameLayout != null) {
            Iterator it = k9.a.B(frameLayout).iterator();
            while (it.hasNext()) {
                ((View) it.next()).setEnabled(z3);
            }
        }
        FrameLayout frameLayout2 = x0Var.f25604h;
        if (frameLayout2 != null) {
            Iterator it2 = k9.a.B(frameLayout2).iterator();
            while (it2.hasNext()) {
                ((View) it2.next()).setEnabled(z3);
            }
        }
        return mm.n.f17980a;
    }
}
