package w9;

import android.content.ComponentName;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public s9.g f24948e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentName f24949h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f24950i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i f24951j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f24952k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(i iVar, Continuation continuation) {
        super(continuation);
        this.f24951j = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24950i = obj;
        this.f24952k |= Integer.MIN_VALUE;
        return this.f24951j.d(null, null, 0, this);
    }
}
