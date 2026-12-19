package ab;

import com.honeyspace.sdk.database.entity.ItemData;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f331e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f332h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ String f333i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i iVar, int i6, String str, Continuation continuation) {
        super(2, continuation);
        this.f331e = iVar;
        this.f332h = i6;
        this.f333i = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f331e, this.f332h, this.f333i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i iVar = this.f331e;
        ItemData honeyData = iVar.f336i.getHoneyData(this.f332h);
        n nVar = n.f17980a;
        if (honeyData != null) {
            String title = honeyData.getTitle();
            String str = this.f333i;
            if (k.d(title, str)) {
                return nVar;
            }
            honeyData.setTitle(str);
            iVar.f336i.updateItem(honeyData);
        }
        return nVar;
    }
}
