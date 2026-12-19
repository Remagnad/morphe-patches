package ml;

import android.content.Context;
import com.samsung.android.gtscell.data.GtsExpressionBuilder;
import com.samsung.android.gtscell.data.GtsSupplier;
import com.sec.android.app.launcher.R;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements GtsSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f17920a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f17921b;

    public a(c cVar, Context context) {
        this.f17920a = cVar;
        this.f17921b = context;
    }

    @Override // com.samsung.android.gtscell.data.GtsSupplier
    public final Object get(Object obj) {
        String string;
        GtsExpressionBuilder gtsExpressionBuilder = (GtsExpressionBuilder) obj;
        gi.k.m(gtsExpressionBuilder, "t");
        c cVar = this.f17920a;
        int i6 = ((e) cVar).f17928h;
        Context context = this.f17921b;
        switch (i6) {
            case 0:
                gi.k.m(context, "context");
                string = String.format("%s (%s)", Arrays.copyOf(new Object[]{context.getString(R.string.setting_apps_screen_grid), context.getString(R.string.cover_screen)}, 2));
                gi.k.l(string, "format(format, *args)");
                break;
            case 1:
                gi.k.m(context, "context");
                string = context.getString(R.string.setting_apps_screen_grid);
                gi.k.l(string, "context.getString(R.stri…setting_apps_screen_grid)");
                break;
            case 2:
                gi.k.m(context, "context");
                string = String.format("%s (%s)", Arrays.copyOf(new Object[]{context.getString(R.string.setting_folder_grid), context.getString(R.string.cover_screen)}, 2));
                gi.k.l(string, "format(format, *args)");
                break;
            case 3:
                gi.k.m(context, "context");
                string = context.getString(R.string.setting_folder_grid);
                gi.k.l(string, "context.getString(R.string.setting_folder_grid)");
                break;
            case 4:
                gi.k.m(context, "context");
                string = String.format("%s (%s)", Arrays.copyOf(new Object[]{context.getString(R.string.home_screen_screengrid), context.getString(R.string.cover_screen)}, 2));
                gi.k.l(string, "format(format, *args)");
                break;
            default:
                gi.k.m(context, "context");
                string = context.getString(R.string.home_screen_screengrid);
                gi.k.l(string, "context.getString(R.string.home_screen_screengrid)");
                break;
        }
        return gtsExpressionBuilder.setTitle(string).setSubTitle(cVar.a()).build();
    }
}
