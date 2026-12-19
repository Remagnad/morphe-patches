package w9;

import android.content.Context;
import android.net.Uri;
import com.honeyspace.ui.common.trace.TraceUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24932e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24933h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ d f24934i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Context f24935j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Uri f24936k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f24937l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ String f24938m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f24939n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ MutableStateFlow f24940o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ Uri f24941p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, Context context, Uri uri, int i6, String str, boolean z2, MutableStateFlow mutableStateFlow, Uri uri2, Continuation continuation) {
        super(2, continuation);
        this.f24934i = dVar;
        this.f24935j = context;
        this.f24936k = uri;
        this.f24937l = i6;
        this.f24938m = str;
        this.f24939n = z2;
        this.f24940o = mutableStateFlow;
        this.f24941p = uri2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f24934i, this.f24935j, this.f24936k, this.f24937l, this.f24938m, this.f24939n, this.f24940o, this.f24941p, continuation);
        cVar.f24933h = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24932e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f24933h;
            TraceUtils traceUtils = TraceUtils.INSTANCE;
            b bVar = new b(coroutineScope, this.f24934i, this.f24935j, this.f24936k, this.f24937l, this.f24938m, this.f24939n, this.f24940o, this.f24941p, null);
            this.f24932e = 1;
            if (traceUtils.setTagSuspend("getDrawableFromUri", bVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
