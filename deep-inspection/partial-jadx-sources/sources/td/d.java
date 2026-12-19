package td;

import android.view.ViewGroup;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ f f23041e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(f fVar, Continuation continuation) {
        super(2, continuation);
        this.f23041e = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f23041e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        f fVar = this.f23041e;
        KeyButtonRipple keyButtonRipple = new KeyButtonRipple(fVar.f23044a, fVar.f23047d, R.dimen.key_button_ripple_max_width);
        keyButtonRipple.setType(KeyButtonRipple.Type.OVAL);
        fVar.f23048e = keyButtonRipple;
        fVar.f23047d.setBackground(fVar.f23048e);
        fVar.f23047d.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        return n.f17980a;
    }
}
