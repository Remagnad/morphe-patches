package dj;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f9060e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f9061h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9062i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f9063j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y f9064k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f9065l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(y yVar, Continuation continuation) {
        super(continuation);
        this.f9064k = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9063j = obj;
        this.f9065l |= Integer.MIN_VALUE;
        return this.f9064k.l(0, this);
    }
}
