package x8;

import android.content.Context;
import android.net.Uri;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.DisplayHelper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class h implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f25243e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Provider f25244h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Provider f25245i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f25246j;

    static {
        Uri.parse("content://com.sec.android.desktopmode.uiservice.SettingsProvider/settings");
    }

    @Inject
    public h(DisplayHelper displayHelper, ClassicDexModeHelper classicDexModeHelper, @ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, Provider<a> provider, d dVar, Provider<y8.a> provider2) {
        k.m(displayHelper, "displayHelper");
        k.m(classicDexModeHelper, "dexModeHelper");
        k.m(context, "context");
        k.m(coroutineScope, "applicationScope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(provider, "appsPanelProvider");
        k.m(dVar, "togglePanel");
        k.m(provider2, "dexSpaceAccessor");
        this.f25243e = coroutineScope;
        this.f25244h = provider;
        this.f25245i = provider2;
        this.f25246j = "DeXLaunchService";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25246j;
    }
}
