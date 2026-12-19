package q4;

import android.content.Context;
import com.android.homescreen.settings.HomeModeChangeActivity;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class u extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20592e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HomeModeChangeActivity f20593h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ u(HomeModeChangeActivity homeModeChangeActivity, int i6) {
        super(0);
        this.f20592e = i6;
        this.f20593h = homeModeChangeActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f20592e;
        HomeModeChangeActivity homeModeChangeActivity = this.f20593h;
        switch (i6) {
            case 0:
                return Boolean.valueOf(((HoneySpaceInfo) homeModeChangeActivity.f20541j.getValue()).isHomeOnlySpace());
            default:
                Context applicationContext = homeModeChangeActivity.getApplicationContext();
                gi.k.l(applicationContext, "applicationContext");
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(applicationContext), SingletonEntryPoint.class)).getOpenThemeDataSource();
        }
    }
}
