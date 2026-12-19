package af;

import android.widget.ImageView;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g f420e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ImageView f421h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ye.a f422i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, ImageView imageView, ye.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f420e = gVar;
        this.f421h = imageView;
        this.f422i = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f420e, this.f421h, this.f422i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ImageView imageView = this.f421h;
        k.l(imageView, "this@apply");
        int i6 = this.f422i.f26097a;
        this.f420e.getClass();
        imageView.setImageBitmap(ActivityManagerWrapper.getInstance().getTaskThumbnail(i6, false).thumbnail);
        return n.f17980a;
    }
}
