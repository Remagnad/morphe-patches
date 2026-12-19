package n8;

import android.content.Context;
import android.content.res.ApkAssets;
import android.content.res.Resources;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.NavigationModeSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public final class e implements LogTag, NavigationModeSource {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f18101e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f18102h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f18103i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f18104j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f18105k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f18106l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StateFlow f18107m;

    @Inject
    public e(CoroutineScope coroutineScope, @ApplicationContext Context context) {
        k.m(coroutineScope, "applicationScope");
        k.m(context, "context");
        this.f18101e = coroutineScope;
        this.f18102h = context;
        this.f18103i = "NavigationModeSource";
        this.f18104j = "android.intent.action.OVERLAY_CHANGED";
        this.f18105k = "config_navBarInteractionMode";
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(NaviMode.THREE_BUTTON);
        this.f18106l = MutableStateFlow;
        this.f18107m = FlowKt.asStateFlow(MutableStateFlow);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new c(this, null), 3, null);
    }

    public static final NaviMode a(e eVar) {
        Resources resources;
        Context context = eVar.f18102h;
        Context contextCreatePackageContext = context.createPackageContext("android", 0);
        if (contextCreatePackageContext == null || (resources = contextCreatePackageContext.getResources()) == null) {
            resources = context.getResources();
        }
        int integer = resources.getInteger(resources.getIdentifier(eVar.f18105k, "integer", "android"));
        LogTagBuildersKt.info(eVar, "loadNaviMode " + integer + " " + eVar.b());
        if (integer == 0) {
            return NaviMode.THREE_BUTTON;
        }
        if (integer == 1) {
            return NaviMode.TWO_BUTTONS;
        }
        if (integer != 2) {
            return integer != 3 ? NaviMode.THREE_BUTTON : NaviMode.S_GESTURE;
        }
        return NaviMode.NO_BUTTON;
    }

    public final String b() {
        ApkAssets[] apkAssets = this.f18102h.getResources().getAssets().getApkAssets();
        k.l(apkAssets, "context.resources.assets.getApkAssets()");
        return j.j1(apkAssets, ParserConstants.NEW_LINE, 0, 62);
    }

    @Override // com.honeyspace.sdk.NavigationModeSource
    public final StateFlow getMode() {
        return this.f18107m;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18103i;
    }

    @Override // com.honeyspace.sdk.NavigationModeSource
    public final void updateNaviMode() {
        LogTagBuildersKt.info(this, "naviMode update: manual");
        BuildersKt__Builders_commonKt.launch$default(this.f18101e, null, null, new d(this, null), 3, null);
    }
}
