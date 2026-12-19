package nl;

import android.os.Bundle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f18257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Bundle f18258h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18259i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f18260j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18261k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(m mVar, Continuation continuation) {
        super(continuation);
        this.f18260j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18259i = obj;
        this.f18261k |= Integer.MIN_VALUE;
        return this.f18260j.e(null, this);
    }
}
