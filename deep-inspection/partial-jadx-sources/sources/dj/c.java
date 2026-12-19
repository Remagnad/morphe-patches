package dj;

import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y f8953e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ui.i f8954h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f8955i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public kotlin.jvm.internal.x f8956j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Iterable f8957k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f8958l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f8959m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f8960n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ y f8961o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f8962p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(y yVar, Continuation continuation) {
        super(continuation);
        this.f8961o = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8960n = obj;
        this.f8962p |= Integer.MIN_VALUE;
        return this.f8961o.d(null, 0, this);
    }
}
