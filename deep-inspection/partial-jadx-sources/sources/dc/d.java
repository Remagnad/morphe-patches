package dc;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f8648e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f8649h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m f8650i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f8651j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(m mVar, Continuation continuation) {
        super(continuation);
        this.f8650i = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8649h = obj;
        this.f8651j |= Integer.MIN_VALUE;
        return this.f8650i.d(0, this);
    }
}
