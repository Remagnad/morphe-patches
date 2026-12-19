package fa;

import com.honeyspace.common.utils.ApplicationSearchHelper;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q f10922e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f10923h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(q qVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f10922e = qVar;
        this.f10923h = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f10922e, this.f10923h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ApplicationSearchHelper applicationSearchHelper = ApplicationSearchHelper.INSTANCE;
        q qVar = this.f10922e;
        return applicationSearchHelper.getSearchResult(qVar.f10924e, this.f10923h, qVar.A);
    }
}
