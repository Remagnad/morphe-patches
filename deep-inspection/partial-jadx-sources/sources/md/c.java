package md;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f17740e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Set f17741h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Set f17742i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Set f17743j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ArrayList f17744k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Iterator f17745l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Set f17746m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public /* synthetic */ Object f17747n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ k f17748o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f17749p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(k kVar, Continuation continuation) {
        super(continuation);
        this.f17748o = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17747n = obj;
        this.f17749p |= Integer.MIN_VALUE;
        return this.f17748o.a(null, null, null, this);
    }
}
