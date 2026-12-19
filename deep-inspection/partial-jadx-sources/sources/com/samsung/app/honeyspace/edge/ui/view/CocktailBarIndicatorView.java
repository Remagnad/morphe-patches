package com.samsung.app.honeyspace.edge.ui.view;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.widget.ImageView;
import android.widget.LinearLayout;
import cl.d;
import com.sec.android.app.launcher.R;
import dl.c;
import f.l;
import hk.f;
import hk.j;
import k9.a;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarIndicatorView extends LinearLayout {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f8089j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f8090e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ValueAnimator f8091h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8092i;

    public CocktailBarIndicatorView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f8090e = null;
        this.f8092i = -1;
        this.f8090e = new l(this);
    }

    public static void a(CocktailBarIndicatorView cocktailBarIndicatorView, int i6) {
        int count = cocktailBarIndicatorView.getCount();
        if (count <= 0) {
            return;
        }
        int count2 = cocktailBarIndicatorView.getRevolvableAdapter().getCount();
        int i10 = 6 - (count2 - 6);
        if (count2 > 6 && i6 > i10) {
            i6 -= ((i6 - i10) + 1) / 2;
        }
        if (i6 < 0) {
            return;
        }
        cocktailBarIndicatorView.removeAllViews();
        c revolvableAdapter = cocktailBarIndicatorView.getRevolvableAdapter();
        int i11 = 0;
        while (i11 < count) {
            int count3 = cocktailBarIndicatorView.getRevolvableAdapter().getCount();
            int i12 = 6 - (count3 - 6);
            int i13 = (count3 <= 6 || i11 <= i12) ? i11 : (i11 - i12) + i11;
            d item = revolvableAdapter.getItem(i13);
            ImageView imageView = new ImageView(f.b().a());
            if (item != null) {
                imageView.setImageResource(item.getIndexDrawableId());
            }
            if (i11 == i6) {
                imageView.setSelected(true);
            }
            Resources resources = f.b().a().getResources();
            int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.panel_index_icon_padding_left);
            int iF = (j.f(cocktailBarIndicatorView.getContext()) / 2) + resources.getDimensionPixelSize(R.dimen.panel_index_padding_strat);
            if (cocktailBarIndicatorView.getLayoutDirection() == 1) {
                if (i11 == (b() ? count - 1 : 0)) {
                    dimensionPixelSize = iF;
                }
                int i14 = b() ? 0 : dimensionPixelSize;
                if (!b()) {
                    dimensionPixelSize = 0;
                }
                imageView.setPaddingRelative(i14, 0, dimensionPixelSize, 0);
            } else {
                if (i11 == (b() ? 0 : count - 1)) {
                    dimensionPixelSize = iF;
                }
                int i15 = b() ? dimensionPixelSize : 0;
                if (b()) {
                    dimensionPixelSize = 0;
                }
                imageView.setPaddingRelative(i15, 0, dimensionPixelSize, 0);
            }
            cocktailBarIndicatorView.addView(imageView);
            imageView.setTag(Integer.valueOf(i13));
            i11++;
        }
    }

    public static boolean b() {
        return a.J() == 0;
    }

    private int getCount() {
        c revolvableAdapter = getRevolvableAdapter();
        if (revolvableAdapter == null) {
            return 0;
        }
        int count = revolvableAdapter.getCount();
        if (count > 6) {
            return 6;
        }
        return count;
    }

    private c getRevolvableAdapter() {
        return wk.a.e(getContext()).f25093d;
    }

    public final void c(int i6, int i10, String str) {
        String string = getResources().getString(R.string.accessibility_panel_revolving, Integer.valueOf(i6 + 1), Integer.valueOf(getRevolvableAdapter().getCount()));
        setContentDescription(string);
        if ((i10 != 1 || this.f8092i == i6) && !j.f13890c) {
            return;
        }
        this.f8092i = i6;
        if (hi.a.Q0(hk.a.a(getContext()).f13843a)) {
            announceForAccessibility(str + " " + string);
        }
    }

    public final void d() {
        if (getCount() > 1) {
            ValueAnimator valueAnimator = this.f8091h;
            if (valueAnimator != null) {
                valueAnimator.end();
                this.f8091h = null;
            }
            setAlpha(1.0f);
            setVisibility(0);
            this.f8090e.removeMessages(3);
            if (hk.a.a(getContext()).f13844b) {
                return;
            }
            l lVar = this.f8090e;
            lVar.sendMessageDelayed(lVar.obtainMessage(3), 3000L);
        }
    }
}
