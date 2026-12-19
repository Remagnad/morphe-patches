package j9;

import android.os.CancellationSignal;
import com.honeyspace.search.datamodel.provider.ApplicationProvider;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15138e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplicationProvider f15139h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f15140i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ long f15141j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f15142k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ CancellationSignal f15143l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(ApplicationProvider applicationProvider, String str, long j10, boolean z2, CancellationSignal cancellationSignal, Continuation continuation) {
        super(2, continuation);
        this.f15139h = applicationProvider;
        this.f15140i = str;
        this.f15141j = j10;
        this.f15142k = z2;
        this.f15143l = cancellationSignal;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f15139h, this.f15140i, this.f15141j, this.f15142k, this.f15143l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15138e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ApplicationProvider applicationProvider = this.f15139h;
            String str = this.f15140i;
            k.l(str, "decodeKeyword");
            long j10 = this.f15141j;
            boolean z2 = this.f15142k;
            CancellationSignal cancellationSignal = this.f15143l;
            if (cancellationSignal == null) {
                cancellationSignal = new CancellationSignal();
            }
            this.f15138e = 1;
            obj = ApplicationProvider.a(applicationProvider, str, j10, z2, cancellationSignal, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return obj;
    }
}
