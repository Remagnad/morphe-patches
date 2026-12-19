package ra;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.PopupWindow;
import android.widget.TableRow;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f21543a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LayoutInflater f21544b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final PreferenceDataSource f21545c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ta.d f21546d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AccessibilityUtils f21547e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final um.a f21548f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final PopupWindow f21549g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final mm.j f21550h;

    public p0(View view, LayoutInflater layoutInflater, PreferenceDataSource preferenceDataSource, ta.d dVar, AccessibilityUtils accessibilityUtils, j jVar) {
        gi.k.m(layoutInflater, "layoutInflater");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        this.f21543a = view;
        this.f21544b = layoutInflater;
        this.f21545c = preferenceDataSource;
        this.f21546d = dVar;
        this.f21547e = accessibilityUtils;
        this.f21548f = jVar;
        PopupWindow popupWindow = new PopupWindow(view.getContext());
        popupWindow.setBackgroundDrawable(null);
        popupWindow.setOutsideTouchable(false);
        popupWindow.setFocusable(true);
        this.f21549g = popupWindow;
        this.f21550h = gi.k.G(new r9.b(9, this));
    }

    public final void a(oa.y yVar, Context context) {
        if (gi.k.d(this.f21545c.getApplistSortType().getValue(), PreferenceDataSource.SortType.ALPHABETIC_GRID.name())) {
            TableRow tableRow = yVar.f18848e;
            CharSequence text = yVar.f18851j.getText();
            tableRow.setContentDescription(((Object) text) + " " + context.getString(R.string.selected));
            CharSequence text2 = yVar.f18853l.getText();
            yVar.f18849h.setContentDescription(((Object) text2) + " " + context.getString(R.string.not_selected));
            return;
        }
        TableRow tableRow2 = yVar.f18848e;
        CharSequence text3 = yVar.f18851j.getText();
        tableRow2.setContentDescription(((Object) text3) + " " + context.getString(R.string.not_selected));
        CharSequence text4 = yVar.f18853l.getText();
        yVar.f18849h.setContentDescription(((Object) text4) + " " + context.getString(R.string.selected));
    }
}
