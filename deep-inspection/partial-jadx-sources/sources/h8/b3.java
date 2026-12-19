package h8;

import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.field.DisplayType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class b3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g3 f12810e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f12811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DisplayType f12812i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b3(g3 g3Var, String str, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f12810e = g3Var;
        this.f12811h = str;
        this.f12812i = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b3(this.f12810e, this.f12811h, this.f12812i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HoneyDataSource honeyDataSource = this.f12810e.honeyDataSource;
        if (honeyDataSource != null) {
            return honeyDataSource.getHoneyGroupData(this.f12811h, this.f12812i);
        }
        gi.k.Z("honeyDataSource");
        throw null;
    }
}
