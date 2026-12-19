package ce;

import com.android.systemui.shared.recents.model.Task;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f4563e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Task f4564h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f4565i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ j f4566j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f4567k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(j jVar, Continuation continuation) {
        super(continuation);
        this.f4566j = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4565i = obj;
        this.f4567k |= Integer.MIN_VALUE;
        return j.b(this.f4566j, null, false, this);
    }
}
