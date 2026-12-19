package k;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.g0;
import androidx.appcompat.widget.l0;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.android.homescreen.settings.AboutPageActivity;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class e implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15880e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f15881h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f15880e = i6;
        this.f15881h = obj;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        Button button;
        int width;
        int i6 = this.f15880e;
        Object obj = this.f15881h;
        switch (i6) {
            case 0:
                android.support.v4.media.e.w(obj);
                throw null;
            case 1:
                e0 e0Var = (e0) obj;
                if (e0Var.a()) {
                    View view = e0Var.w;
                    if (view == null || !view.isShown()) {
                        e0Var.dismiss();
                        return;
                    } else {
                        e0Var.f15889o.q();
                        return;
                    }
                }
                return;
            case 2:
                AppCompatSpinner appCompatSpinner = (AppCompatSpinner) obj;
                if (!appCompatSpinner.getInternalPopup().a()) {
                    appCompatSpinner.f802l.j(g0.b(appCompatSpinner), g0.a(appCompatSpinner));
                }
                ViewTreeObserver viewTreeObserver = appCompatSpinner.getViewTreeObserver();
                if (viewTreeObserver != null) {
                    androidx.appcompat.widget.f0.a(viewTreeObserver, this);
                    return;
                }
                return;
            case 3:
                l0 l0Var = (l0) obj;
                l0Var.r();
                l0Var.q();
                return;
            case 4:
                AboutPageActivity aboutPageActivity = (AboutPageActivity) obj;
                y1.a aVar = aboutPageActivity.f4760m;
                if (aVar == null) {
                    gi.k.Z("binding");
                    throw null;
                }
                jl.a aVar2 = (jl.a) aVar.f25911b;
                boolean z2 = aboutPageActivity.getResources().getConfiguration().orientation == 1;
                if (z2) {
                    y1.a aVar3 = aboutPageActivity.f4760m;
                    if (aVar3 == null) {
                        gi.k.Z("binding");
                        throw null;
                    }
                    width = ((CoordinatorLayout) aVar3.f25912c).getWidth();
                } else {
                    y1.a aVar4 = aboutPageActivity.f4760m;
                    if (aVar4 == null) {
                        gi.k.Z("binding");
                        throw null;
                    }
                    width = ((CoordinatorLayout) aVar4.f25912c).getWidth() / 2;
                }
                y1.a aVar5 = aboutPageActivity.f4760m;
                if (aVar5 == null) {
                    gi.k.Z("binding");
                    throw null;
                }
                int height = ((CoordinatorLayout) aVar5.f25912c).getHeight();
                int fraction = (int) aboutPageActivity.getResources().getFraction(R.fraction.about_page_button_default_width, width, 1);
                int fraction2 = (int) aboutPageActivity.getResources().getFraction(R.fraction.about_page_button_max_width, width, 1);
                aVar2.f15718q.setMinWidth(fraction);
                aVar2.f15718q.setMaxWidth(fraction2);
                AppCompatButton appCompatButton = aVar2.f15719r;
                appCompatButton.setMinWidth(fraction);
                appCompatButton.setMaxWidth(fraction2);
                Button button2 = aVar2.f15710i;
                button2.setMinWidth(fraction);
                button2.setMaxWidth(fraction2);
                int fraction3 = (int) aboutPageActivity.getResources().getFraction(R.fraction.about_page_blank_top_mid_height, height, 1);
                int fraction4 = (int) aboutPageActivity.getResources().getFraction(R.fraction.about_page_blank_bot_height, height, 1);
                if (z2) {
                    View view2 = aVar2.f15716o;
                    ViewGroup.LayoutParams layoutParams = view2 != null ? view2.getLayoutParams() : null;
                    if (layoutParams != null) {
                        layoutParams.height = fraction3;
                    }
                    View view3 = aVar2.f15715n;
                    ViewGroup.LayoutParams layoutParams2 = view3 != null ? view3.getLayoutParams() : null;
                    if (layoutParams2 != null) {
                        layoutParams2.height = fraction3;
                    }
                    View view4 = aVar2.f15714m;
                    ViewGroup.LayoutParams layoutParams3 = view4 != null ? view4.getLayoutParams() : null;
                    if (layoutParams3 != null) {
                        layoutParams3.height = fraction4;
                    }
                }
                float fraction5 = aboutPageActivity.getResources().getFraction(ModelFeature.Companion.isTabletModel() ? R.fraction.about_page_license_button_tab_margin : R.fraction.about_page_license_button_phone_margin, height, 1);
                if (z2) {
                    LinearLayout linearLayout = aVar2.f15711j;
                    ViewGroup.LayoutParams layoutParams4 = linearLayout != null ? linearLayout.getLayoutParams() : null;
                    gi.k.k(layoutParams4, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                    LinearLayout.LayoutParams layoutParams5 = (LinearLayout.LayoutParams) layoutParams4;
                    layoutParams5.setMargins(0, (int) fraction5, 0, 0);
                    linearLayout.setLayoutParams(layoutParams5);
                }
                y1.a aVar6 = aboutPageActivity.f4760m;
                if (aVar6 != null) {
                    ((CoordinatorLayout) aVar6.f25912c).getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    return;
                } else {
                    gi.k.Z("binding");
                    throw null;
                }
            default:
                SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) obj;
                snackbarContentLayout.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                SnackbarContentLayout snackbarContentLayout2 = snackbarContentLayout.f5230k;
                if (snackbarContentLayout2 == null || (button = snackbarContentLayout.f5227h) == null || button.getVisibility() != 0) {
                    return;
                }
                snackbarContentLayout2.post(new androidx.activity.e(23, this));
                return;
        }
    }
}
