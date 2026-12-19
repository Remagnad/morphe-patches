package dj;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f9053e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f9054h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f9055i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f9056j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f9057k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ y f9058l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f9059m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(y yVar, Continuation continuation) {
        super(continuation);
        this.f9058l = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9057k = obj;
        this.f9059m |= Integer.MIN_VALUE;
        return this.f9058l.k(this);
    }
}
