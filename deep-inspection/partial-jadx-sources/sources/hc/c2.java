package hc;

import android.content.res.Resources;
import android.widget.ImageView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i2 f13225e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ImageView f13226h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Resources f13227i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public kotlin.jvm.internal.z f13228j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13229k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f13230l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ i2 f13231m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f13232n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c2(i2 i2Var, Continuation continuation) {
        super(continuation);
        this.f13231m = i2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13230l = obj;
        this.f13232n |= Integer.MIN_VALUE;
        return i2.a(this.f13231m, null, 0, this);
    }
}
