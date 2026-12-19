package k2;

import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.facebook.shimmer.ShimmerFrameLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ImageView f16028e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Drawable f16029h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ShimmerFrameLayout f16030i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(ImageView imageView, Drawable drawable, ShimmerFrameLayout shimmerFrameLayout, Continuation continuation) {
        super(2, continuation);
        this.f16028e = imageView;
        this.f16029h = drawable;
        this.f16030i = shimmerFrameLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f16028e, this.f16029h, this.f16030i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f16028e.setImageDrawable(this.f16029h);
        ShimmerFrameLayout shimmerFrameLayout = this.f16030i;
        shimmerFrameLayout.setVisibility(8);
        shimmerFrameLayout.b();
        return n.f17980a;
    }
}
