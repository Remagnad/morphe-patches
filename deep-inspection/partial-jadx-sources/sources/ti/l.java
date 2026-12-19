package ti;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23156e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List f23157h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f23158i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ w f23159j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23160k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(w wVar, Continuation continuation) {
        super(continuation);
        this.f23159j = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23158i = obj;
        this.f23160k |= Integer.MIN_VALUE;
        return this.f23159j.m(0, this);
    }
}
