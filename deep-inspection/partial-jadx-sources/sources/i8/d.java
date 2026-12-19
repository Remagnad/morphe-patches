package i8;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.sdk.source.HomeUpDataSource;
import java.util.HashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f14120e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f14121h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f14122i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(g gVar, Context context, Continuation continuation) {
        super(2, continuation);
        this.f14121h = gVar;
        this.f14122i = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f14121h, this.f14122i, continuation);
        dVar.f14120e = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((HomeUpDataSource.BackgroundDimData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.BackgroundDimData backgroundDimData = (HomeUpDataSource.BackgroundDimData) this.f14120e;
        g gVar = this.f14121h;
        LogTagBuildersKt.info(gVar, "backgroundDim : " + backgroundDimData);
        gVar.d().updateHomeUpBackgroundDimData(backgroundDimData);
        HashMap map = gVar.f14134n;
        Context context = this.f14122i;
        HoneyBackground honeyBackground = (HoneyBackground) map.get(Boxing.boxInt(context.hashCode()));
        if (honeyBackground != null && honeyBackground.supportHomeUpDim()) {
            gVar.checkAndUpdateBackgroundEffect(null, context.hashCode(), honeyBackground, false);
        }
        return mm.n.f17980a;
    }
}
