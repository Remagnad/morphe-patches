package s9;

import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f22102e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ c9.i0 f22103h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f22104i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22105j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ i0 f22106k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(kotlin.jvm.internal.x xVar, c9.w0 w0Var, i0 i0Var, Continuation continuation) {
        super(3, continuation);
        this.f22104i = xVar;
        this.f22105j = w0Var;
        this.f22106k = i0Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj).intValue();
        b0 b0Var = new b0(this.f22104i, this.f22105j, this.f22106k, (Continuation) obj3);
        b0Var.f22102e = iIntValue;
        b0Var.f22103h = (c9.i0) obj2;
        return b0Var.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int i6;
        MutableStateFlow mutableStateFlowA;
        ShortcutInfo shortcutInfo;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i10 = this.f22102e;
        c9.i0 i0Var = this.f22103h;
        boolean z2 = i0Var instanceof c9.t;
        if (z2) {
            i6 = 11;
        } else {
            i6 = i0Var instanceof c9.c ? 18 : 12;
        }
        int i11 = i6;
        boolean z3 = i0Var instanceof c9.c;
        i0 i0Var2 = this.f22106k;
        Bitmap shortcutIcon = (!z3 || (shortcutInfo = ((c9.c) i0Var).f4182m) == null) ? null : i0Var2.f22185l.getShortcutIcon(shortcutInfo);
        this.f22104i.f16617e = z3 ? 0 : 2;
        int i12 = z2 ? 2 : 0;
        c9.w0 w0Var = this.f22105j;
        String str = w0Var.f4268a;
        String strD = i0Var.d();
        if (shortcutIcon != null) {
            i0Var2.f22184k.getClass();
            mutableStateFlowA = w9.d.a(i0Var2.f22180e, shortcutIcon);
        } else {
            mutableStateFlowA = null;
        }
        return new u9.c(i11, str, i10, strD, null, null, null, null, null, w0Var.f4269b, mutableStateFlowA, i0Var instanceof c9.c ? null : i0Var.f4210g, null, i0Var.c(), 0, null, false, i0Var2.f22192s, null, i12, new n(i0Var, i0Var2, w0Var, i10, 4), 3125744);
    }
}
