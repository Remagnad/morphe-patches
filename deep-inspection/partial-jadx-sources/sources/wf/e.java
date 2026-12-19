package wf;

import android.os.Bundle;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f25029e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f25030h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f25031i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Bundle f25032j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f25033k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ f f25034l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f25035m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar, Continuation continuation) {
        super(continuation);
        this.f25034l = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f25033k = obj;
        this.f25035m |= Integer.MIN_VALUE;
        return this.f25034l.compose(null, null, null, this);
    }
}
