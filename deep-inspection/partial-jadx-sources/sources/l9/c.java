package l9;

import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import o9.u;

/* JADX INFO: loaded from: classes.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public u f16777e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f16778h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f16779i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ArrayList f16780j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f16781k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ d f16782l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f16783m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, Continuation continuation) {
        super(continuation);
        this.f16782l = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f16781k = obj;
        this.f16783m |= Integer.MIN_VALUE;
        return this.f16782l.g(null, this);
    }
}
