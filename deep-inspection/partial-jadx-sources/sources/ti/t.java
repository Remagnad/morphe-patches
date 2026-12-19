package ti;

import android.content.ComponentName;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23202e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentName f23203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23204i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23205j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f23206k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ w f23207l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f23208m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(w wVar, Continuation continuation) {
        super(continuation);
        this.f23207l = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23206k = obj;
        this.f23208m |= Integer.MIN_VALUE;
        return this.f23207l.u(0, 0, 0, null, this);
    }
}
