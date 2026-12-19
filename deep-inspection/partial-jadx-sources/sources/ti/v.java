package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23217e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f23218h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f23219i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f23220j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23221k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(w wVar, Continuation continuation) {
        super(continuation);
        this.f23220j = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23219i = obj;
        this.f23221k |= Integer.MIN_VALUE;
        return this.f23220j.v(0, null, this);
    }
}
