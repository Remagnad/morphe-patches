package hc;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f13295e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f13296h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f13297i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k f13298j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13299k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(k kVar, Continuation continuation) {
        super(continuation);
        this.f13298j = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13297i = obj;
        this.f13299k |= Integer.MIN_VALUE;
        return this.f13298j.moveItem(0, this);
    }
}
