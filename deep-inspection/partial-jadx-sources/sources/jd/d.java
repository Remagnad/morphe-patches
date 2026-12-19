package jd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i f15472e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15473h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i f15474i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15475j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(i iVar, Continuation continuation) {
        super(continuation);
        this.f15474i = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15473h = obj;
        this.f15475j |= Integer.MIN_VALUE;
        return i.b(this.f15474i, this);
    }
}
