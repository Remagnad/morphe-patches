package tb;

import android.content.Context;
import android.content.res.Resources;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f23017e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f23018h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f23019i;

    public b(Context context, int i6, int i10) {
        super(context, null);
        this.f23017e = i10;
        this.f23018h = e.n(context, 22);
        this.f23019i = e.n(context, 21);
        setLayoutParams(new FrameLayout.LayoutParams(-2, -2));
        b(i6);
        if (getChildCount() == 0) {
            Resources resources = getResources();
            k.l(resources, "resources");
            FrameLayout frameLayoutA = a(resources);
            Resources resources2 = getResources();
            k.l(resources2, "resources");
            addView(a(resources2));
            ViewGroup.LayoutParams layoutParams = frameLayoutA.getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            frameLayoutA.setLayoutParams((FrameLayout.LayoutParams) layoutParams);
        }
    }

    private final DeviceStatusSource getDeviceStatusSource() {
        return (DeviceStatusSource) this.f23019i.getValue();
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f23018h.getValue();
    }

    public final FrameLayout a(Resources resources) {
        FrameLayout frameLayout = new FrameLayout(getContext());
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setForeground(resources.getDrawable(R.drawable.drop_target_cancel_circle_red_land, null));
        return frameLayout;
    }

    public final void b(int i6) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel() || (companion.isFoldModel() && DeviceStatusSource.DefaultImpls.isMainState$default(getDeviceStatusSource(), false, 1, null))) {
            layoutParams2.width = (int) getResources().getDimension(R.dimen.drop_target_cancel_circle_width_fold_tablet);
            layoutParams2.height = (int) getResources().getDimension(R.dimen.drop_target_cancel_circle_height_fold_tablet);
            layoutParams2.topMargin = 0;
            layoutParams2.leftMargin = 0;
            layoutParams2.rightMargin = 0;
        } else if (getWindowBounds().isLandscape()) {
            layoutParams2.width = (((int) getResources().getFraction(R.fraction.circle_container_horizontal_margin_ratio, getWindowBounds().getBaseScreenSize().x, 1)) * 2) + i6;
            layoutParams2.height = (int) getResources().getFraction(R.fraction.drop_target_cancel_size_height, getWindowBounds().getBaseScreenSize().y, 1);
            layoutParams2.topMargin = 0;
            layoutParams2.leftMargin = this.f23017e;
            layoutParams2.rightMargin = 0;
        } else {
            int fraction = (int) getResources().getFraction(R.fraction.drop_target_shift_horizontal_margin_ratio, getWindowBounds().getBaseScreenSize().x, 1);
            layoutParams2.topMargin = (int) getResources().getFraction(R.fraction.drop_target_shift_top_margin_ratio, getWindowBounds().getBaseScreenSize().y, 1);
            layoutParams2.height = ((int) getResources().getFraction(R.fraction.drop_target_bar_cancel_size_height, getWindowBounds().getBaseScreenSize().y, 1)) - (layoutParams2.topMargin * 2);
            layoutParams2.width = getWindowBounds().getBaseScreenSize().x - (fraction * 2);
        }
        layoutParams2.gravity = 49;
        setLayoutParams(layoutParams2);
    }
}
