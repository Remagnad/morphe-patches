package p8;

import android.content.Context;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.DisplayType;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.AppsListPlugin;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class n extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19831e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w f19832h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f19833i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Boolean f19834j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(w wVar, Context context, Boolean bool, Continuation continuation) {
        super(2, continuation);
        this.f19832h = wVar;
        this.f19833i = context;
        this.f19834j = bool;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n(this.f19832h, this.f19833i, this.f19834j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19831e;
        if (i6 == 0) {
            uh.a.l0(obj);
            w wVar = this.f19832h;
            List<ItemGroupData> honeyGroupData = w.f(wVar).getHoneyGroupData(HoneyType.APPLIST.getType(), DisplayType.Companion.getType(this.f19833i.getResources().getConfiguration().semDisplayDeviceType));
            StringBuilder sb2 = new StringBuilder("appsListConsumer  ");
            Boolean bool = this.f19834j;
            sb2.append(bool);
            LogTagBuildersKt.info(wVar, sb2.toString());
            if (!honeyGroupData.isEmpty()) {
                LogTagBuildersKt.info(wVar, "appsListConsumer  " + honeyGroupData.get(0));
                x xVar = (x) wVar.b().get(Boxing.boxInt(5));
                if (xVar != null) {
                    Plugin pluginA = xVar.a();
                    AppsListPlugin appsListPlugin = pluginA instanceof AppsListPlugin ? (AppsListPlugin) pluginA : null;
                    if (appsListPlugin != null) {
                        appsListPlugin.setFeatureState(gi.k.d("com.samsung.android.app.homestar", honeyGroupData.get(0).getRefPackageName()));
                    }
                }
                gi.k.l(bool, PerformancePolicy.ENABLED);
                if (bool.booleanValue()) {
                    z2 = !gi.k.d("com.samsung.android.app.homestar", honeyGroupData.get(0).getRefPackageName());
                    honeyGroupData.get(0).setRefPackageName("com.samsung.android.app.homestar");
                } else {
                    z2 = honeyGroupData.get(0).getRefPackageName() != null;
                    honeyGroupData.get(0).setRefPackageName(null);
                }
                if (z2) {
                    LogTagBuildersKt.info(wVar, "appsListConsumer rebuild");
                    w.f(wVar).updateItemGroup(honeyGroupData.get(0));
                    q8.g gVarG = wVar.g();
                    this.f19831e = 1;
                    if (HoneyGeneratedComponentManager.DefaultImpls.rebuildComponent$default(gVarG, 0, this, 1, null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
