package v8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i f24273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f24274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f24275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f24276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ um.a f24277k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(i iVar, String str, int i6, int i10, um.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f24273e = iVar;
        this.f24274h = str;
        this.f24275i = i6;
        this.f24276j = i10;
        this.f24277k = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f24273e, this.f24274h, this.f24275i, this.f24276j, this.f24277k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objN;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean zIsRunning = BnrUtils.INSTANCE.isRunning();
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f24275i;
        String str = this.f24274h;
        i iVar = this.f24273e;
        if (zIsRunning) {
            StringBuilder sbT = android.support.v4.media.e.t("skip ", str, " ");
            sbT.append(i4.e.D(i6));
            sbT.append(" - bnr running ");
            sbT.append(this.f24276j);
            LogTagBuildersKt.info(iVar, sbT.toString());
            return nVar;
        }
        try {
            this.f24277k.mo181invoke();
            objN = nVar;
        } catch (Throwable th2) {
            objN = uh.a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            StringBuilder sbT2 = android.support.v4.media.e.t("Error occurred while ", str, " ");
            sbT2.append(i4.e.D(i6));
            sbT2.append(". ");
            sbT2.append(thA);
            LogTagBuildersKt.info(iVar, sbT2.toString());
        }
        return nVar;
    }
}
