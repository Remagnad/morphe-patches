package dj;

import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f9003e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentKey f9004h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f9005i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y f9006j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f9007k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(y yVar, Continuation continuation) {
        super(continuation);
        this.f9006j = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9005i = obj;
        this.f9007k |= Integer.MIN_VALUE;
        return this.f9006j.h(null, null, null, null, false, this);
    }
}
