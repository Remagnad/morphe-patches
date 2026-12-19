package ce;

import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ComponentKey f4554e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f4555h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j f4556i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4557j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(j jVar, Continuation continuation) {
        super(continuation);
        this.f4556i = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f4555h = obj;
        this.f4557j |= Integer.MIN_VALUE;
        return j.a(this.f4556i, null, this);
    }
}
