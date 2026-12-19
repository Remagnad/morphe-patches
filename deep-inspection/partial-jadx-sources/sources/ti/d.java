package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23093e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f23094h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f23095i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23096j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f23097k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23098l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f23099m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(w wVar, Continuation continuation) {
        super(continuation);
        this.f23098l = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23097k = obj;
        this.f23099m |= Integer.MIN_VALUE;
        return this.f23098l.c(0, null, this);
    }
}
