package nl;

import android.content.res.Configuration;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f18270e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Configuration f18271h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18272i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f18273j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18274k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(m mVar, Continuation continuation) {
        super(continuation);
        this.f18273j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18272i = obj;
        this.f18274k |= Integer.MIN_VALUE;
        return this.f18273j.f(this);
    }
}
