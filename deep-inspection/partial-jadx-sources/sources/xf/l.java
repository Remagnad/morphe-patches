package xf;

import android.content.res.Configuration;
import androidx.fragment.app.y;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f25683h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneyScreen f25684i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ p f25685j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f25686k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Configuration f25687l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int f25688m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f25689n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(HoneyScreen honeyScreen, p pVar, List list, Configuration configuration, int i6, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f25684i = honeyScreen;
        this.f25685j = pVar;
        this.f25686k = list;
        this.f25687l = configuration;
        this.f25688m = i6;
        this.f25689n = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f25684i, this.f25685j, this.f25686k, this.f25687l, this.f25688m, this.f25689n, continuation);
        lVar.f25683h = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25682e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f25683h;
            HoneyScreen honeyScreen = this.f25684i;
            gi.k.k(honeyScreen, "null cannot be cast to non-null type com.honeyspace.sdk.Honey");
            StateFlow<Boolean> drawingFinishingState = ((Honey) honeyScreen).getDrawingFinishingState();
            if (drawingFinishingState == null) {
                return mm.n.f17980a;
            }
            k kVar = new k(this.f25685j, this.f25686k, coroutineScope, this.f25687l, this.f25688m, this.f25689n);
            this.f25682e = 1;
            if (drawingFinishingState.collect(kVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
