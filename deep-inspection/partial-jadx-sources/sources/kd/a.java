package kd;

import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f16438e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CopyOnWriteArrayList f16439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16440i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f16441j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f16442k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f16443l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ d f16444m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f16445n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(d dVar, Continuation continuation) {
        super(continuation);
        this.f16444m = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f16443l = obj;
        this.f16445n |= Integer.MIN_VALUE;
        return this.f16444m.a(false, false, 0, this);
    }
}
