package ml;

import android.content.Context;
import com.samsung.android.gtscell.data.GtsExpressionBuilder;
import com.samsung.android.gtscell.data.GtsSupplier;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements GtsSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Context f17949a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f17950b;

    public l(Context context, boolean z2) {
        this.f17949a = context;
        this.f17950b = z2;
    }

    @Override // com.samsung.android.gtscell.data.GtsSupplier
    public final Object get(Object obj) {
        GtsExpressionBuilder gtsExpressionBuilder = (GtsExpressionBuilder) obj;
        gi.k.m(gtsExpressionBuilder, "t");
        Context context = this.f17949a;
        String string = context.getString(R.string.home_screen_layout);
        gi.k.l(string, "context.getString(R.string.home_screen_layout)");
        GtsExpressionBuilder title = gtsExpressionBuilder.setTitle(string);
        String string2 = context.getString(this.f17950b ? R.string.home_screen_mode_only_home : R.string.home_screen_mode_apps);
        gi.k.l(string2, "context.getString(\n     …                        )");
        return title.setSubTitle(string2).build();
    }
}
