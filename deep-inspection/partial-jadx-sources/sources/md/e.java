package md;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k f17765e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f17766h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17767i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k f17768j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17769k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(k kVar, Continuation continuation) {
        super(continuation);
        this.f17768j = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17767i = obj;
        this.f17769k |= Integer.MIN_VALUE;
        return k.e(this.f17768j, this);
    }
}
