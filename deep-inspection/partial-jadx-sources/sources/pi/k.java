package pi;

import android.content.Context;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.sec.android.app.launcher.R;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final GlobalSettingsDataSource f20389a;

    @Inject
    public k(GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f20389a = globalSettingsDataSource;
    }

    public final int a(int i6, boolean z2) {
        boolean z3 = ki.c.f16551a;
        boolean zC = ki.b.c();
        GlobalSettingsDataSource globalSettingsDataSource = this.f20389a;
        Integer num = (zC && z2) ? (Integer) globalSettingsDataSource.get(ki.a.f16541b).getValue() : (Integer) globalSettingsDataSource.get(ki.a.f16542c).getValue();
        gi.k.j(num);
        return num.intValue() > 0 ? num.intValue() : i6;
    }

    public final float b() {
        boolean z2 = ki.c.f16551a;
        if (!ki.b.c()) {
            return 1.0f;
        }
        SettingsKey settingsKey = ki.a.f16543d;
        GlobalSettingsDataSource globalSettingsDataSource = this.f20389a;
        Integer num = (Integer) globalSettingsDataSource.get(settingsKey).getValue();
        Integer num2 = (Integer) globalSettingsDataSource.get(ki.a.f16544e).getValue();
        if (num == null || num2 == null || num.intValue() <= 0 || num2.intValue() <= 0) {
            return 1.0f;
        }
        return num.intValue() / num2.intValue();
    }

    public final int c(int i6, boolean z2) {
        boolean z3 = ki.c.f16551a;
        boolean zC = ki.b.c();
        GlobalSettingsDataSource globalSettingsDataSource = this.f20389a;
        Integer num = (zC && z2) ? (Integer) globalSettingsDataSource.get(ki.a.f16543d).getValue() : (Integer) globalSettingsDataSource.get(ki.a.f16544e).getValue();
        gi.k.j(num);
        return num.intValue() > 0 ? num.intValue() : i6;
    }

    public final int d(Context context, boolean z2) {
        gi.k.m(context, "context");
        return c(context.getResources().getDimensionPixelSize(R.dimen.edge_panel_width), z2);
    }

    public final boolean e() {
        SettingsKey settingsKey = ki.a.f16540a;
        Integer num = (Integer) this.f20389a.get(ki.a.f16550k).getValue();
        return num != null && num.intValue() == 1;
    }
}
