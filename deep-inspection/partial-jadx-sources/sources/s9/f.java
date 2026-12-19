package s9;

import android.content.ComponentName;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g f22155e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentName f22156h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f22157i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f22158j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22159k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(g gVar, Continuation continuation) {
        super(continuation);
        this.f22158j = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22157i = obj;
        this.f22159k |= Integer.MIN_VALUE;
        return this.f22158j.a(null, 0, false, this);
    }
}
