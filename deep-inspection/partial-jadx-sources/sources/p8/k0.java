package p8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.PluginInstanceManager;
import com.sec.android.app.launcher.plugins.PluginManagerImpl;
import java.io.PrintWriter;
import java.util.function.BiConsumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k0 implements BiConsumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19806a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f19807b;

    public /* synthetic */ k0(int i6, Object obj) {
        this.f19806a = i6;
        this.f19807b = obj;
    }

    @Override // java.util.function.BiConsumer
    public final void accept(Object obj, Object obj2) {
        CoroutineScope coroutineScope;
        int i6 = this.f19806a;
        Object obj3 = this.f19807b;
        switch (i6) {
            case 0:
                u0 u0Var = (u0) obj3;
                Boolean bool = (Boolean) obj;
                Integer num = (Integer) obj2;
                gi.k.m(u0Var, "this$0");
                LogTagBuildersKt.info(u0Var, "FinderAccessPlugin  " + bool + ", " + num);
                PreferenceDataSource preferenceDataSourceC = u0Var.c();
                if (bool.booleanValue() && (num == null || num.intValue() != 0)) {
                    boolean z2 = (num.intValue() & 2) != 0;
                    boolean z3 = (num.intValue() & 4) != 0;
                    kotlin.jvm.internal.v vVar = new kotlin.jvm.internal.v();
                    vVar.f16615e = preferenceDataSourceC.getHomeUp().getFinderAccess().getValue().getShowNotification();
                    CoroutineScope coroutineScope2 = u0Var.f19901h;
                    if (coroutineScope2 != null) {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new m0(z2, u0Var, vVar, preferenceDataSourceC, z3, null), 3, null);
                    }
                } else if ((preferenceDataSourceC.getHomeUp().getFinderAccess().getValue().getInHome() || preferenceDataSourceC.getHomeUp().getFinderAccess().getValue().getInApps()) && (coroutineScope = u0Var.f19901h) != null) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new l0(u0Var, preferenceDataSourceC, null), 3, null);
                }
                break;
            default:
                PluginManagerImpl.lambda$dump$0((PrintWriter) obj3, (String) obj, (PluginInstanceManager) obj2);
                break;
        }
    }
}
