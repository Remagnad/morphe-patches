package nl;

import android.view.View;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18262e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f18263h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f18264i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ String f18265j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Long f18266k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f18267l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int f18268m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f18269n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(m mVar, View view, String str, Long l10, int i6, int i10, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f18263h = mVar;
        this.f18264i = view;
        this.f18265j = str;
        this.f18266k = l10;
        this.f18267l = i6;
        this.f18268m = i10;
        this.f18269n = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f18263h, this.f18264i, this.f18265j, this.f18266k, this.f18267l, this.f18268m, this.f18269n, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        String strA;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18262e;
        if (i6 == 0) {
            uh.a.l0(obj);
            m mVar = this.f18263h;
            p pVarC = mVar.c();
            View view = this.f18264i;
            String str = this.f18265j;
            if (str != null) {
                strA = str + "/" + this.f18266k + ".png";
            } else {
                strA = mVar.c().a();
            }
            int i10 = this.f18267l;
            int i11 = this.f18268m;
            boolean z2 = this.f18269n;
            this.f18262e = 1;
            if (pVarC.d(view, strA, i10, i11, z2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
