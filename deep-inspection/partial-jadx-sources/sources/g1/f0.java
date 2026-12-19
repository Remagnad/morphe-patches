package g1;

import java.io.FileInputStream;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f11462e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public FileInputStream f11463h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f11464i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k0 f11465j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f11466k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11465j = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11464i = obj;
        this.f11466k |= Integer.MIN_VALUE;
        return this.f11465j.g(this);
    }
}
