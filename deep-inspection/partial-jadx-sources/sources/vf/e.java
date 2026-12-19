package vf;

import android.os.Bundle;
import android.view.ViewGroup;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f f24541e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f24542h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public byte[] f24543i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Bundle f24544j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f24545k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ f f24546l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f24547m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar, Continuation continuation) {
        super(continuation);
        this.f24546l = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24545k = obj;
        this.f24547m |= Integer.MIN_VALUE;
        return this.f24546l.compose(null, null, null, this);
    }
}
