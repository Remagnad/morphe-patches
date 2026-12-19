package dc;

import android.content.ComponentName;
import android.os.UserHandle;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ComponentName f8652e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public UserHandle f8653h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8654i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f8655j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f8656k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(m mVar, Continuation continuation) {
        super(continuation);
        this.f8655j = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8654i = obj;
        this.f8656k |= Integer.MIN_VALUE;
        return this.f8655j.e(null, null, this);
    }
}
