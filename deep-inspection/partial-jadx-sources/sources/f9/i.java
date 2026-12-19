package f9;

import com.honeyspace.sdk.source.entity.ComponentKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f10562e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ComponentKey f10563h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Mutex f10564i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f10565j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ j f10566k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f10567l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(j jVar, Continuation continuation) {
        super(continuation);
        this.f10566k = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10565j = obj;
        this.f10567l |= Integer.MIN_VALUE;
        return this.f10566k.d(null, this);
    }
}
