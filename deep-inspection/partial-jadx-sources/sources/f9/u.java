package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class u extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f10719e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Mutex f10720h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f10721i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y f10722j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10723k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(y yVar, Continuation continuation) {
        super(continuation);
        this.f10722j = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10721i = obj;
        this.f10723k |= Integer.MIN_VALUE;
        return this.f10722j.c(this);
    }
}
