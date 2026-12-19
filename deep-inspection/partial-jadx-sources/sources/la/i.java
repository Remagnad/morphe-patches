package la;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f16812e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ApplistViewModel f16813h;

    public i(Context context, ApplistViewModel applistViewModel) {
        gi.k.m(context, "context");
        gi.k.m(applistViewModel, "viewModel");
        this.f16812e = context;
        this.f16813h = applistViewModel;
    }

    @Override // la.a
    public final boolean a(View view, ha.e eVar) {
        gi.k.m(view, ParserConstants.ATTR_ICON);
        IconItem iconItemC = eVar.c();
        AppItem appItem = iconItemC instanceof AppItem ? (AppItem) iconItemC : null;
        if (appItem == null) {
            return false;
        }
        OverlayAppsHelper.INSTANCE.executeAppItem(this.f16812e, view, appItem, this.f16813h.f6688s1 ? 3 : 1);
        return false;
    }
}
