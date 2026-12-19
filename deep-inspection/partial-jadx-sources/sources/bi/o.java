package bi;

import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DeletePairAppActivity f3840e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f3841h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DeletePairAppActivity f3842i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3843j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(DeletePairAppActivity deletePairAppActivity, Continuation continuation) {
        super(continuation);
        this.f3842i = deletePairAppActivity;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f3841h = obj;
        this.f3843j |= Integer.MIN_VALUE;
        return DeletePairAppActivity.d(this.f3842i, this);
    }
}
