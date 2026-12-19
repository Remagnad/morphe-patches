package f3;

import java.util.concurrent.atomic.AtomicInteger;
import kotlin.coroutines.ContinuationInterceptor;
import kotlin.coroutines.CoroutineContext;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes.dex */
public final class n0 implements CoroutineContext.Element {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final qh.a f10257j = new qh.a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Job f10258e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContinuationInterceptor f10259h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicInteger f10260i;

    public n0(CompletableJob completableJob, ContinuationInterceptor continuationInterceptor) {
        gi.k.m(completableJob, "transactionThreadControlJob");
        gi.k.m(continuationInterceptor, "transactionDispatcher");
        this.f10258e = completableJob;
        this.f10259h = continuationInterceptor;
        this.f10260i = new AtomicInteger(0);
    }

    @Override // kotlin.coroutines.CoroutineContext.Element, kotlin.coroutines.CoroutineContext
    public final Object fold(Object obj, um.e eVar) {
        return CoroutineContext.Element.DefaultImpls.fold(this, obj, eVar);
    }

    @Override // kotlin.coroutines.CoroutineContext.Element, kotlin.coroutines.CoroutineContext
    public final CoroutineContext.Element get(CoroutineContext.Key key) {
        return CoroutineContext.Element.DefaultImpls.get(this, key);
    }

    @Override // kotlin.coroutines.CoroutineContext.Element
    public final CoroutineContext.Key getKey() {
        return f10257j;
    }

    @Override // kotlin.coroutines.CoroutineContext.Element, kotlin.coroutines.CoroutineContext
    public final CoroutineContext minusKey(CoroutineContext.Key key) {
        return CoroutineContext.Element.DefaultImpls.minusKey(this, key);
    }

    @Override // kotlin.coroutines.CoroutineContext
    public final CoroutineContext plus(CoroutineContext coroutineContext) {
        return CoroutineContext.Element.DefaultImpls.plus(this, coroutineContext);
    }
}
