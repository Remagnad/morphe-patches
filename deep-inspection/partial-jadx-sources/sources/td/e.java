package td;

import android.view.ViewGroup;
import android.widget.FrameLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ f f23042e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FrameLayout f23043h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar, FrameLayout frameLayout, Continuation continuation) {
        super(2, continuation);
        this.f23042e = fVar;
        this.f23043h = frameLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f23042e, this.f23043h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        f fVar = this.f23042e;
        ViewGroup viewGroup = (ViewGroup) fVar.f23047d.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(fVar.f23047d);
        }
        FrameLayout frameLayout = this.f23043h;
        frameLayout.setVisibility(0);
        frameLayout.removeAllViews();
        frameLayout.addView(fVar.f23047d);
        return n.f17980a;
    }
}
