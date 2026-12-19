package dj;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.jvm.internal.z;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f9046e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ui.i f9047h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public z f9048i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f9049j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f9050k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ y f9051l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f9052m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(y yVar, Continuation continuation) {
        super(continuation);
        this.f9051l = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9050k = obj;
        this.f9052m |= Integer.MIN_VALUE;
        return this.f9051l.j(null, null, null, this);
    }
}
