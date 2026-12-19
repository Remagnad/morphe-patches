package androidx.appcompat.widget;

import android.app.Activity;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l4 implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1160e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f1161h;

    public /* synthetic */ l4(int i6, Object obj) {
        this.f1160e = i6;
        this.f1161h = obj;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        int i6 = this.f1160e;
        int i10 = 2;
        Object obj = this.f1161h;
        switch (i6) {
            case 0:
                Toolbar toolbar = (Toolbar) obj;
                int i11 = Toolbar.f914h0;
                toolbar.getClass();
                toolbar.post(new f.e(i10, toolbar, toolbar));
                break;
            default:
                AboutEdgeScreenFragment aboutEdgeScreenFragment = (AboutEdgeScreenFragment) obj;
                Activity activity = aboutEdgeScreenFragment.f7926h;
                if (activity != null) {
                    DisplayMetrics displayMetrics = new DisplayMetrics();
                    ((WindowManager) activity.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
                    Resources resources = aboutEdgeScreenFragment.getResources();
                    int i12 = resources.getConfiguration().orientation == 2 ? displayMetrics.widthPixels / 2 : displayMetrics.widthPixels;
                    int fraction = (int) resources.getFraction(R.fraction.settings_contained_button_min_width_percent, i12, 1);
                    int fraction2 = (int) resources.getFraction(R.fraction.settings_contained_button_max_width_percent, i12, 1);
                    TextView textView = (TextView) aboutEdgeScreenFragment.f7926h.findViewById(R.id.open_source_license);
                    textView.setMinWidth(fraction);
                    textView.setMaxWidth(fraction2);
                    aboutEdgeScreenFragment.f7928j.setMinWidth(fraction);
                    aboutEdgeScreenFragment.f7928j.setMaxWidth(fraction2);
                    if (resources.getConfiguration().orientation == 1) {
                        int fraction3 = (int) resources.getFraction(R.fraction.settings_about_page_item_vertical_margin, displayMetrics.heightPixels, 1);
                        TextView textView2 = (TextView) aboutEdgeScreenFragment.f7926h.findViewById(R.id.app_name);
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textView2.getLayoutParams();
                        layoutParams.topMargin = fraction3;
                        textView2.setLayoutParams(layoutParams);
                        ViewGroup viewGroup = (ViewGroup) aboutEdgeScreenFragment.f7926h.findViewById(R.id.open_source_license_container);
                        if (viewGroup.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
                            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) viewGroup.getLayoutParams();
                            layoutParams2.bottomMargin = fraction3 - resources.getDimensionPixelSize(R.dimen.setting_about_page_button_padding);
                            viewGroup.setLayoutParams(layoutParams2);
                        }
                    }
                    aboutEdgeScreenFragment.f7926h.getWindow().getDecorView().getViewTreeObserver().removeOnGlobalLayoutListener(aboutEdgeScreenFragment.f7937s);
                    aboutEdgeScreenFragment.f7937s = null;
                    break;
                }
                break;
        }
    }
}
