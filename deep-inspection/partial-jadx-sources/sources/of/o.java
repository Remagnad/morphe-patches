package of;

import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditPage;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19208e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ MinusOneEditPage f19209h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(MinusOneEditPage minusOneEditPage, Continuation continuation) {
        super(2, continuation);
        this.f19209h = minusOneEditPage;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f19209h, continuation);
        oVar.f19208e = ((Boolean) obj).booleanValue();
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f19208e;
        MinusOneEditPage minusOneEditPage = this.f19209h;
        minusOneEditPage.setEnabled(z2);
        Object parent = minusOneEditPage.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        View view = (View) parent;
        float[] fArr = new float[1];
        fArr[0] = z2 ? 0.99f : 0.4f;
        ViewExtensionKt.animateAlpha(view, fArr).start();
        return mm.n.f17980a;
    }
}
