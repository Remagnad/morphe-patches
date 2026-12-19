package nl;

import android.graphics.Picture;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f18289e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f18290h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Picture f18291i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f18292j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f18293k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ p f18294l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f18295m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(p pVar, Continuation continuation) {
        super(continuation);
        this.f18294l = pVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18293k = obj;
        this.f18295m |= Integer.MIN_VALUE;
        return this.f18294l.d(null, null, 0, 0, false, this);
    }
}
