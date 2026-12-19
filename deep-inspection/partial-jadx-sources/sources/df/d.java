package df;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f8843e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f8844h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f8845i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f8846j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f8847k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Object f8848l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Object f8849m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public CharSequence f8850n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public /* synthetic */ Object f8851o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ f f8852p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f8853q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(f fVar, Continuation continuation) {
        super(continuation);
        this.f8852p = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8851o = obj;
        this.f8853q |= Integer.MIN_VALUE;
        return f.d(this.f8852p, null, null, null, this);
    }
}
