package hc;

import android.widget.ImageView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13259e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i2 f13260h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ImageView f13261i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f13262j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f13263k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e2(i2 i2Var, ImageView imageView, int i6, kotlin.jvm.internal.z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13260h = i2Var;
        this.f13261i = imageView;
        this.f13262j = i6;
        this.f13263k = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e2(this.f13260h, this.f13261i, this.f13262j, this.f13263k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13259e;
        ImageView imageView = this.f13261i;
        if (i6 == 0) {
            uh.a.l0(obj);
            gi.k.l(imageView, "this@apply");
            this.f13259e = 1;
            if (i2.a(this.f13260h, imageView, this.f13262j, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        imageView.setContentDescription((CharSequence) this.f13263k.f16619e);
        return mm.n.f17980a;
    }
}
