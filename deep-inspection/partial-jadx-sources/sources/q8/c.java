package q8;

import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20801e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f20802h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f20803i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f20804j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20805k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f20806l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f20807m;

    @Inject
    public c(@ApplicationContext Context context, CoroutineScope coroutineScope, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f20801e = context;
        this.f20802h = coroutineScope;
        this.f20803i = globalSettingsDataSource;
        this.f20804j = "EasyModeChecker";
        SettingsKey settingsKey = new SettingsKey(SettingsKey.Type.SYSTEM, "easy_mode_switch", SettingsKey.Data.INT, 1);
        this.f20805k = -1;
        this.f20806l = gi.k.G(new b(this, 0));
        this.f20807m = gi.k.G(new b(this, 1));
        Integer num = (Integer) globalSettingsDataSource.get(settingsKey).getValue();
        if (num != null) {
            this.f20805k = num.intValue();
        }
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(settingsKey), new a(this, null)), coroutineScope);
    }

    public final String a() {
        if (!b().contains(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY)) {
            return Rune.Companion.getSUPPORT_CHINA_MODEL() ? HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME : HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME;
        }
        String string = b().getString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        return string == null ? HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME : string;
    }

    public final SharedPreferences b() {
        return (SharedPreferences) this.f20806l.getValue();
    }

    public final void c() {
        String str;
        SharedPreferences.Editor editorEdit = b().edit();
        int i6 = this.f20805k;
        if (i6 != 0) {
            str = i6 != 2 ? HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME : HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME;
        } else {
            str = HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME;
        }
        editorEdit.putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, str).apply();
        LogTagBuildersKt.info(this, "updateSpacePreference : " + this.f20805k);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20804j;
    }
}
