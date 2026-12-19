package n9;

import android.content.Context;
import android.os.CancellationSignal;
import com.honeyspace.search.provider.ContentSearchProvider;
import f9.c2;
import f9.l0;
import g9.f0;
import g9.l2;
import g9.q2;
import g9.v;
import g9.x2;
import gi.k;
import java.util.concurrent.CountDownLatch;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f18112e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CountDownLatch f18113h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public z f18114i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f18115j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f18116k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f18117l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ String f18118m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ ContentSearchProvider f18119n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ CountDownLatch f18120o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ z f18121p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(String str, String str2, ContentSearchProvider contentSearchProvider, CountDownLatch countDownLatch, z zVar, Continuation continuation) {
        super(2, continuation);
        this.f18117l = str;
        this.f18118m = str2;
        this.f18119n = contentSearchProvider;
        this.f18120o = countDownLatch;
        this.f18121p = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f18117l, this.f18118m, this.f18119n, this.f18120o, this.f18121p, continuation);
        bVar.f18116k = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0088  */
    /* JADX WARN: Code duplicated, block: B:36:0x00d6 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ContentSearchProvider contentSearchProvider;
        String str;
        f0 x2Var;
        CountDownLatch countDownLatch;
        z zVar;
        a aVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18115j;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f18116k;
            contentSearchProvider = this.f18119n;
            Context context = contentSearchProvider.getContext();
            k.j(context);
            str = this.f18117l;
            k.m(str, "cpName");
            String str2 = this.f18118m;
            k.m(str2, "query");
            int iHashCode = str.hashCode();
            if (iHashCode != -1998723398) {
                if (iHashCode != 103780019) {
                    if (iHashCode == 1842975634 && str.equals("netflix")) {
                        x2Var = new q2(str2, new l0(context));
                    } else {
                        x2Var = null;
                    }
                } else if (str.equals("melon")) {
                    x2Var = new l2(str2);
                } else {
                    x2Var = null;
                }
            } else if (str.equals("spotify")) {
                x2Var = new x2(str2, new c2(context));
            } else {
                x2Var = null;
            }
            if (x2Var != null) {
                Context context2 = contentSearchProvider.getContext();
                k.j(context2);
                v vVar = new v(context2, new CancellationSignal(), coroutineScope, null);
                this.f18116k = contentSearchProvider;
                this.f18112e = str;
                CountDownLatch countDownLatch2 = this.f18120o;
                this.f18113h = countDownLatch2;
                z zVar2 = this.f18121p;
                this.f18114i = zVar2;
                this.f18115j = 1;
                Flow flowF = x2Var.f(vVar);
                if (flowF == coroutine_suspended) {
                    return coroutine_suspended;
                }
                countDownLatch = countDownLatch2;
                obj = flowF;
                zVar = zVar2;
                aVar = new a(contentSearchProvider, str, countDownLatch, zVar);
                this.f18116k = null;
                this.f18112e = null;
                this.f18113h = null;
                this.f18114i = null;
                this.f18115j = 2;
                if (((Flow) obj).collect(aVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i6 == 1) {
            zVar = this.f18114i;
            countDownLatch = this.f18113h;
            str = this.f18112e;
            contentSearchProvider = (ContentSearchProvider) this.f18116k;
            uh.a.l0(obj);
            aVar = new a(contentSearchProvider, str, countDownLatch, zVar);
            this.f18116k = null;
            this.f18112e = null;
            this.f18113h = null;
            this.f18114i = null;
            this.f18115j = 2;
            if (((Flow) obj).collect(aVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
