package xf;

import android.os.Bundle;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f25655e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f25656h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f25657i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Bundle f25658j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f25659k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ p f25660l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f25661m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(p pVar, Continuation continuation) {
        super(continuation);
        this.f25660l = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f25659k = obj;
        this.f25661m |= Integer.MIN_VALUE;
        return this.f25660l.compose(null, null, null, this);
    }
}
