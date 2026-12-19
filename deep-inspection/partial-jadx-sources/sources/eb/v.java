package eb;

import android.widget.EditText;
import com.honeyspace.ui.common.tips.TipPopup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9588e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9589h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9589h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v vVar = new v(this.f9589h, continuation);
        vVar.f9588e = obj;
        return vVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((v) create((String) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0047  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        u1 u1Var;
        EditText titleView;
        EditText titleView2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f9588e;
        o0 o0Var = this.f9589h;
        boolean zI = o0Var.p().i();
        mm.n nVar = mm.n.f17980a;
        if (!zI) {
            return nVar;
        }
        o0Var.f9508s = str;
        if (gi.k.d(str, "3")) {
            if (o0Var.n().P == 1) {
                u1 u1Var2 = o0Var.p().f9613h;
                z2 = u1Var2 != null && (titleView2 = u1Var2.getTitleView()) != null && titleView2.isFocused();
            }
            if (z2 && (u1Var = o0Var.p().f9613h) != null && (titleView = u1Var.getTitleView()) != null) {
                titleView.onEditorAction(6);
            }
            u1 u1Var3 = o0Var.p().f9613h;
            if (u1Var3 != null) {
                TipPopup tipPopup = u1Var3.f9584p;
                if (tipPopup != null && tipPopup.isShowing()) {
                    tipPopup.dismiss(false);
                }
                u1Var3.f9584p = null;
            }
        }
        return nVar;
    }
}
