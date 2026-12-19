package p8;

import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19785e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HoneySpaceInfo f19786h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j f19787i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ q8.g f19788j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(HoneySpaceInfo honeySpaceInfo, j jVar, q8.g gVar, Continuation continuation) {
        super(2, continuation);
        this.f19786h = honeySpaceInfo;
        this.f19787i = jVar;
        this.f19788j = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f19786h, this.f19787i, this.f19788j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19785e;
        if (i6 == 0) {
            uh.a.l0(obj);
            BnrUtils bnrUtils = BnrUtils.INSTANCE;
            HoneySpaceInfo honeySpaceInfo = this.f19786h;
            boolean zNeedToChangeSpace = bnrUtils.needToChangeSpace(honeySpaceInfo.isHomeOnlySpace());
            j jVar = this.f19787i;
            if (zNeedToChangeSpace) {
                String str = honeySpaceInfo.isHomeOnlySpace() ? HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME : HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME;
                LogTagBuildersKt.info(jVar, "[Restore Complete] need mode change to : ".concat(str));
                jVar.f19793e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, str).apply();
            } else {
                LogTagBuildersKt.info(jVar, "[Restore Complete] Rebuild");
                this.f19785e = 1;
                if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(this.f19788j, 0, this, 1, null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
