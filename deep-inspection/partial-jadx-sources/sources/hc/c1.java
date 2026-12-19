package hc;

import android.view.View;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f13224e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13224e = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c1(this.f13224e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c1 c1Var = (c1) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatCellLayout hotseatCellLayout = this.f13224e.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        Iterator it = k9.a.B(hotseatCellLayout).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setImportantForAccessibility(0);
        }
        return mm.n.f17980a;
    }
}
