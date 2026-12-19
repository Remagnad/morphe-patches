package eb;

import android.graphics.Bitmap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f9259e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public bb.g f9260h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Bitmap f9261i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f9262j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f9263k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f9264l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ o0 f9265m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9266n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(o0 o0Var, Continuation continuation) {
        super(continuation);
        this.f9265m = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9264l = obj;
        this.f9266n |= Integer.MIN_VALUE;
        return this.f9265m.h(null, null, false, this);
    }
}
