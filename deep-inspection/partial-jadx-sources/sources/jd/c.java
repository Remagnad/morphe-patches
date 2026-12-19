package jd;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i f15465e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f15466h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f15467i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f15468j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f15469k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ i f15470l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f15471m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(i iVar, Continuation continuation) {
        super(continuation);
        this.f15470l = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f15469k = obj;
        this.f15471m |= Integer.MIN_VALUE;
        return this.f15470l.c(this);
    }
}
