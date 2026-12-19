package il;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SmartSwitchReceiver;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14584e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SmartSwitchReceiver f14585h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BnrUtils.BnrResult f14586i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(SmartSwitchReceiver smartSwitchReceiver, BnrUtils.BnrResult bnrResult, Continuation continuation) {
        super(2, continuation);
        this.f14585h = smartSwitchReceiver;
        this.f14586i = bnrResult;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f14585h, this.f14586i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14584e;
        if (i6 == 0) {
            uh.a.l0(obj);
            BnrUtils bnrUtils = BnrUtils.INSTANCE;
            SmartSwitchReceiver smartSwitchReceiver = this.f14585h;
            if (!bnrUtils.needToChangeSpace(((HoneySpaceInfo) smartSwitchReceiver.f8141j.getValue()).isHomeOnlySpace()) || this.f14586i.isSecondRestore()) {
                Context context = smartSwitchReceiver.f8142k;
                if (context == null) {
                    gi.k.Z("context");
                    throw null;
                }
                LogTagBuildersKt.infoToFile$default(smartSwitchReceiver, context, smartSwitchReceiver.f8143l, "[Restore Complete] Rebuild", null, 8, null);
                q8.g gVar = smartSwitchReceiver.honeySpaceComponentManager;
                if (gVar == null) {
                    gi.k.Z("honeySpaceComponentManager");
                    throw null;
                }
                this.f14584e = 1;
                if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVar, 0, this, 1, null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                String str = ((HoneySpaceInfo) smartSwitchReceiver.f8141j.getValue()).isHomeOnlySpace() ? HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME : HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME;
                Context context2 = smartSwitchReceiver.f8142k;
                if (context2 == null) {
                    gi.k.Z("context");
                    throw null;
                }
                LogTagBuildersKt.infoToFile$default(smartSwitchReceiver, context2, smartSwitchReceiver.f8143l, "[Restore Complete] need mode change to : ".concat(str), null, 8, null);
                Context context3 = smartSwitchReceiver.f8142k;
                if (context3 == null) {
                    gi.k.Z("context");
                    throw null;
                }
                context3.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, str).apply();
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
