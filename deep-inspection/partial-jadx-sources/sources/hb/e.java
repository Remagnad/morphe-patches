package hb;

import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f13034e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentKey f13035h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f13036i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public i0 f13037j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f13038k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f13039l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ i0 f13040m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f13041n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f13040m = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f13039l = obj;
        this.f13041n |= Integer.MIN_VALUE;
        return i0.b(this.f13040m, null, this);
    }
}
