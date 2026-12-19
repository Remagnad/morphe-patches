package uf;

import android.os.Bundle;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public e f23999e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f24000h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Bundle f24001i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f24002j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ e f24003k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f24004l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(e eVar, Continuation continuation) {
        super(continuation);
        this.f24003k = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24002j = obj;
        this.f24004l |= Integer.MIN_VALUE;
        return this.f24003k.compose(null, null, null, this);
    }
}
