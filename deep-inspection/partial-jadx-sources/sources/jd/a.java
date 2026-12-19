package jd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i f15456e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f15457h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f15458i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f15459j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f15460k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ i f15461l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f15462m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(i iVar, Continuation continuation) {
        super(continuation);
        this.f15461l = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15460k = obj;
        this.f15462m |= Integer.MIN_VALUE;
        return i.a(this.f15461l, false, 0, this);
    }
}
