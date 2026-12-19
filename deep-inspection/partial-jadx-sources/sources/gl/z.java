package gl;

import android.content.Context;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.di.HoneyComponentEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.plugin.PluginContextWrapper;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyPlugin;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.ui.common.entity.HoneyPot;
import dagger.hilt.EntryPoints;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class z implements HoneyPlugin, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f12558e = "DefaultPlugin";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Context f12559h;

    @Inject
    public kl.a honeyFactory;

    @Inject
    public kl.b honeySpaceFactory;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HoneySpace f12560i;

    @Inject
    public z() {
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final Honey createHoney(HoneyInfo honeyInfo, HoneyData honeyData, Context context) {
        HoneyType honeyType;
        gi.k.m(honeyInfo, "honeyInfo");
        gi.k.m(honeyData, "honeyData");
        LogTagBuildersKt.info(this, "createHoney honeyInfo=" + honeyInfo + " honeyData=" + honeyData + " context=" + (context == null ? "null" : context));
        if (context instanceof PluginContextWrapper) {
            context = this.f12559h;
            if (context == null) {
                gi.k.Z("pluginContext");
                throw null;
            }
        } else if (context == null && (context = this.f12559h) == null) {
            gi.k.Z("pluginContext");
            throw null;
        }
        LifecycleOwner lifecycleOwner = context instanceof LifecycleOwner ? (LifecycleOwner) context : null;
        Lifecycle lifecycle = lifecycleOwner != null ? lifecycleOwner.getLifecycle() : null;
        kl.a aVar = this.honeyFactory;
        if (aVar == null) {
            gi.k.Z("honeyFactory");
            throw null;
        }
        HoneyComponent honeyComponentBuild = ((HoneyComponent.Builder) aVar.f16568e.get()).setContext(context).setLifeCycle(lifecycle).setHoneyInfo(honeyInfo).setHoneyData(honeyData).build();
        HoneyType[] honeyTypeArrValues = HoneyType.values();
        int length = honeyTypeArrValues.length;
        int i6 = 0;
        while (true) {
            if (i6 >= length) {
                honeyType = null;
                break;
            }
            honeyType = honeyTypeArrValues[i6];
            if (gi.k.d(honeyType.getType(), honeyInfo.getType())) {
                break;
            }
            i6++;
        }
        Provider<Honey> provider = ((HoneyComponentEntryPoint) EntryPoints.get(honeyComponentBuild, HoneyComponentEntryPoint.class)).getHoneys().get(honeyType);
        Honey honey = provider != null ? provider.get() : null;
        HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
        if (honeyPot != null) {
            honeyPot.setHiltComponent(honeyComponentBuild);
        }
        if (honey != null) {
            return honey;
        }
        throw new IllegalStateException(com.honeyspace.ui.common.parser.a.j(honeyInfo.getType(), " Honey is not created").toString());
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final HoneySpace createSpace(String str) {
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        LogTagBuildersKt.info(this, "createSpace key=".concat(str));
        kl.b bVar = this.honeySpaceFactory;
        if (bVar == null) {
            gi.k.Z("honeySpaceFactory");
            throw null;
        }
        Map<String, Provider<HoneySpace>> map = bVar.honeySpaceMap;
        if (map == null) {
            gi.k.Z("honeySpaceMap");
            throw null;
        }
        Provider<HoneySpace> provider = map.get(str);
        HoneySpace honeySpace = provider != null ? provider.get() : null;
        if (!gi.k.d(this.f12560i, honeySpace)) {
            HoneySpace honeySpace2 = this.f12560i;
            if (honeySpace2 != null) {
                honeySpace2.onDestroy();
            }
            this.f12560i = honeySpace;
        }
        HoneySpace honeySpace3 = this.f12560i;
        if (honeySpace3 != null) {
            return honeySpace3;
        }
        throw new IllegalStateException("Space is not created".toString());
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final HoneySpace getCurrentSpace(String str) {
        gi.k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        return this.f12560i;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12558e;
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final void onCreate(Context context, Context context2, HoneyFactory honeyFactory, HoneyDataSource honeyDataSource, HoneySystemSource honeySystemSource, HoneySystemController honeySystemController, HoneySharedData honeySharedData) {
        gi.k.m(context, "applicationContext");
        gi.k.m(context2, "pluginContext");
        gi.k.m(honeyFactory, "honeyFactory");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(honeySharedData, "honeySharedData");
        LogTagBuildersKt.info(this, "onCreate");
        this.f12559h = context2;
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final void onDestroy() {
        LogTagBuildersKt.info(this, "onDestroy");
        HoneySpace honeySpace = this.f12560i;
        if (honeySpace != null) {
            honeySpace.onDestroy();
        }
        this.f12560i = null;
    }

    @Override // com.honeyspace.sdk.HoneyPlugin
    public final void setUiContext(Context context) {
        HoneySpace honeySpace;
        gi.k.m(context, "context");
        Context context2 = this.f12559h;
        if (context2 == null) {
            gi.k.Z("pluginContext");
            throw null;
        }
        if (!gi.k.d(context2, context) && (honeySpace = this.f12560i) != null) {
            honeySpace.clearHoney();
        }
        this.f12559h = context;
    }
}
