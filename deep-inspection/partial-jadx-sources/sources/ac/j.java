package ac;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f380e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomescreenViewModel f381h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(HomescreenViewModel homescreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f381h = homescreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f381h, continuation);
        jVar.f380e = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((ClassicDexModeHelper.Mode) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ClassicDexModeHelper.Mode mode = (ClassicDexModeHelper.Mode) this.f380e;
        HomescreenViewModel homescreenViewModel = this.f381h;
        LogTagBuildersKt.info(homescreenViewModel, "updateDexModeState, " + mode);
        MutableStateFlow mutableStateFlow = homescreenViewModel.J;
        ClassicDexModeHelper.Mode.DUAL dual = ClassicDexModeHelper.Mode.DUAL.INSTANCE;
        int i6 = 8;
        mutableStateFlow.setValue(Boxing.boxInt(gi.k.d(mode, dual) ? 8 : 0));
        MutableStateFlow mutableStateFlow2 = homescreenViewModel.L;
        if (!gi.k.d(mode, dual) && !ModelFeature.Companion.isTabletModel() && UserHandleWrapper.INSTANCE.getMyUserId() != 77) {
            i6 = 0;
        }
        mutableStateFlow2.setValue(Boxing.boxInt(i6));
        return n.f17980a;
    }
}
