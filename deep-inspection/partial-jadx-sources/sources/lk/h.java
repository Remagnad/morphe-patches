package lk;

import android.content.ComponentName;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f17211e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Task f17212h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ComponentName f17213i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ComponentKey f17214j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f17215k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f17216l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ t f17217m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f17218n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(t tVar, Continuation continuation) {
        super(continuation);
        this.f17217m = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17216l = obj;
        this.f17218n |= Integer.MIN_VALUE;
        return t.e(this.f17217m, null, this);
    }
}
