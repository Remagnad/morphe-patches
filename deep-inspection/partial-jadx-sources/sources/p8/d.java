package p8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.AppsPageLoopingPlugin;
import com.sec.android.app.launcher.plugins.apptray.BackgroundDimControlPlugin;
import com.sec.android.app.launcher.plugins.home.BlurSettingPlugin;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19766a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ w f19767b;

    public /* synthetic */ d(w wVar, int i6) {
        this.f19766a = i6;
        this.f19767b = wVar;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        CoroutineScope coroutineScope;
        CoroutineScope coroutineScope2;
        CoroutineScope coroutineScope3;
        int i6 = this.f19766a;
        w wVar = this.f19767b;
        switch (i6) {
            case 0:
                Boolean bool = (Boolean) obj;
                gi.k.m(wVar, "this$0");
                LogTagBuildersKt.info(wVar, "AppsPageLoopingPlugin  " + bool);
                x xVar = (x) wVar.f19902i.get(0);
                if (xVar != null) {
                    Plugin plugin = xVar.f19899b;
                    if ((((plugin instanceof AppsPageLoopingPlugin ? (AppsPageLoopingPlugin) plugin : null) == null || (coroutineScope2 = wVar.f19901h) == null) ? null : BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new u(bool, wVar, null), 3, null)) != null) {
                    }
                }
                if (!bool.booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(wVar.a(), null, null, new v(bool, wVar, null), 3, null);
                }
                break;
            case 1:
                Boolean bool2 = (Boolean) obj;
                gi.k.m(wVar, "this$0");
                LogTagBuildersKt.info(wVar, "backgroundDimProviderPlugin  " + bool2);
                x xVar2 = (x) wVar.f19902i.get(2);
                if (xVar2 != null) {
                    Plugin plugin2 = xVar2.f19899b;
                    BackgroundDimControlPlugin backgroundDimControlPlugin = plugin2 instanceof BackgroundDimControlPlugin ? (BackgroundDimControlPlugin) plugin2 : null;
                    if (((backgroundDimControlPlugin == null || (coroutineScope3 = wVar.f19901h) == null) ? null : BuildersKt__Builders_commonKt.launch$default(coroutineScope3, null, null, new q(bool2, backgroundDimControlPlugin, wVar, null), 3, null)) != null) {
                    }
                }
                if (!bool2.booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(wVar.a(), null, null, new r(bool2, wVar, null), 3, null);
                }
                break;
            default:
                Boolean bool3 = (Boolean) obj;
                gi.k.m(wVar, "this$0");
                LogTagBuildersKt.info(wVar, "backgroundBlurPluginConsumer  " + bool3);
                x xVar3 = (x) wVar.f19902i.get(3);
                if (xVar3 != null) {
                    Plugin plugin3 = xVar3.f19899b;
                    BlurSettingPlugin blurSettingPlugin = plugin3 instanceof BlurSettingPlugin ? (BlurSettingPlugin) plugin3 : null;
                    if (((blurSettingPlugin == null || (coroutineScope = wVar.f19901h) == null) ? null : BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new o(bool3, blurSettingPlugin, wVar, null), 3, null)) != null) {
                    }
                }
                if (!bool3.booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(wVar.a(), null, null, new p(bool3, wVar, null), 3, null);
                }
                break;
        }
    }
}
