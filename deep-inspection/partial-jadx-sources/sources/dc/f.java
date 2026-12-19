package dc;

import android.content.ComponentName;
import android.os.UserHandle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ComponentName f8657e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public UserHandle f8658h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8659i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f8660j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f8661k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(m mVar, Continuation continuation) {
        super(continuation);
        this.f8660j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8659i = obj;
        this.f8661k |= Integer.MIN_VALUE;
        return this.f8660j.g(null, null, this);
    }
}
