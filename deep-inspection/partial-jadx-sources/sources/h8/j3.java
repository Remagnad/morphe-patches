package h8;

import android.view.Window;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class j3 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f12843e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f12844h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f12845i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f12846j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Window f12847k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12848l;

    @Inject
    public j3(CoroutineScope coroutineScope, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        this.f12843e = coroutineScope;
        this.f12844h = coroutineDispatcher;
        this.f12845i = "ScreenOffTimeout";
        SettingsKey settingsKey = new SettingsKey(SettingsKey.Type.SYSTEM, "screen_off_timeout", SettingsKey.Data.INT, -1);
        this.f12846j = -1;
        this.f12848l = -1;
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(settingsKey), new i3(this, null)), coroutineScope);
    }

    public final void a(Window window) {
        if (!gi.k.d(this.f12847k, window)) {
            this.f12847k = window;
            this.f12848l = -1;
        }
        if (this.f12847k == null) {
            return;
        }
        int i6 = this.f12846j;
        if (i6 == 120000) {
            b(40000);
            return;
        }
        if (i6 == 300000) {
            b(100000);
        } else if (i6 != 600000) {
            b(-1);
        } else {
            b(200000);
        }
    }

    public final void b(int i6) {
        Window window = this.f12847k;
        if (window != null) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (this.f12848l == i6) {
                LogTagBuildersKt.info(this, "RETURN setScreenOffDimDuration - " + this.f12847k + ", " + attributes + ", " + i6);
                return;
            }
            attributes.semSetScreenDimDuration(i6);
            window.setAttributes(attributes);
            this.f12848l = i6;
            LogTagBuildersKt.info(this, "setScreenOffDimDuration - " + this.f12847k + ", " + attributes + ", " + i6);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12845i;
    }
}
