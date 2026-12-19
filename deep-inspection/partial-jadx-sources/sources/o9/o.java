package o9;

import c9.w0;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class o extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f18704e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w0 f18705h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f18706i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f18707j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18708k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f18709l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ p f18710m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f18711n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(p pVar, Continuation continuation) {
        super(continuation);
        this.f18710m = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18709l = obj;
        this.f18711n |= Integer.MIN_VALUE;
        return this.f18710m.b(null, false, null, 0, this);
    }
}
