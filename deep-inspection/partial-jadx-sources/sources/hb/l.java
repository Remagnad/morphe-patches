package hb;

import com.honeyspace.sdk.source.entity.PackageOperation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f13111e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PackageOperation f13112h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f13113i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f13114j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13115k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f13114j = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13113i = obj;
        this.f13115k |= Integer.MIN_VALUE;
        return i0.z0(this.f13114j, null, this);
    }
}
