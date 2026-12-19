package hc;

import android.view.View;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f13331e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13331e = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i1(this.f13331e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i1 i1Var = (i1) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatCellLayout hotseatCellLayout = this.f13331e.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        Iterator it = k9.a.B(hotseatCellLayout).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setImportantForAccessibility(4);
        }
        return mm.n.f17980a;
    }
}
