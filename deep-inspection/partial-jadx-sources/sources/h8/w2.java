package h8;

import java.util.Iterator;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class w2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y2 f12876e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f12877h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Map f12878i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Iterator f12879j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f12880k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ y2 f12881l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12882m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w2(y2 y2Var, Continuation continuation) {
        super(continuation);
        this.f12881l = y2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12880k = obj;
        this.f12882m |= Integer.MIN_VALUE;
        return y2.b(this.f12881l, null, this);
    }
}
