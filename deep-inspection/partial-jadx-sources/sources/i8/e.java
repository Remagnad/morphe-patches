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
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f14123e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f14124h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f14125i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(g gVar, Context context, Continuation continuation) {
        super(2, continuation);
        this.f14124h = gVar;
        this.f14125i = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f14124h, this.f14125i, continuation);
        eVar.f14123e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((HomeUpDataSource.BackgroundBlurData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.BackgroundBlurData backgroundBlurData = (HomeUpDataSource.BackgroundBlurData) this.f14123e;
        g gVar = this.f14124h;
        LogTagBuildersKt.info(gVar, "backgroundDim : " + backgroundBlurData);
        gVar.d().updateHomeUpBackgroundBlurData(backgroundBlurData);
        HashMap map = gVar.f14134n;
        Context context = this.f14125i;
        HoneyBackground honeyBackground = (HoneyBackground) map.get(Boxing.boxInt(context.hashCode()));
        if (honeyBackground != null && honeyBackground.supportHomeUpBlur()) {
            gVar.checkAndUpdateBackgroundEffect(null, context.hashCode(), honeyBackground, false);
        }
        return mm.n.f17980a;
    }
}
