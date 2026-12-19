package md;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f17773e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f17774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f17775i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17776j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(k kVar, Continuation continuation) {
        super(continuation);
        this.f17775i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17774h = obj;
        this.f17776j |= Integer.MIN_VALUE;
        return this.f17775i.d(this);
    }
}
