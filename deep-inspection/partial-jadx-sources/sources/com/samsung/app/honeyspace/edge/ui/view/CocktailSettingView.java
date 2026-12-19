package com.samsung.app.honeyspace.edge.ui.view;

import android.animation.ValueAnimator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import cl.d;
import com.sec.android.app.launcher.R;
import f.l;
import hk.a;
import hk.f;
import hk.j;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailSettingView extends FrameLayout {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f8093k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FrameLayout f8094e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ViewGroup f8095h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l f8096i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ValueAnimator f8097j;

    public CocktailSettingView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f8096i = null;
        LayoutInflater.from(getContext()).inflate(R.layout.cocktail_setting_layout, this);
        this.f8095h = (ViewGroup) findViewById(R.id.global_setting_noti_badge);
        this.f8094e = (FrameLayout) findViewById(R.id.global_edge_setting_bg);
        if (this.f8096i == null) {
            this.f8096i = new l(this);
        }
    }

    private int getDefaultMarginSettingView() {
        return (j.g(getContext()) + j.c(f.b().a())) - (j.f(getContext()) / 2);
    }

    public final void a() {
        setVisibility(8);
        this.f8094e.setElevation(0.0f);
    }

    public final void b(int i6, int i10) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) getLayoutParams();
        if (i6 == 1) {
            layoutParams.rightMargin = i10;
        } else {
            layoutParams.leftMargin = i10;
        }
        setLayoutParams(layoutParams);
    }

    public final void c(int i6, d dVar) {
        b(i6, dVar.getCocktail() == null ? getDefaultMarginSettingView() : dVar.getPanelWidth() + j.g(getContext()));
    }

    public final void d() {
        ValueAnimator valueAnimator = this.f8097j;
        if (valueAnimator != null) {
            valueAnimator.end();
            this.f8097j = null;
        }
        setAlpha(1.0f);
        setVisibility(0);
        this.f8094e.setElevation(getResources().getDimensionPixelSize(R.dimen.global_edge_setting_button_elevation));
        this.f8096i.removeMessages(0);
        if ((a.a(getContext()).f13844b || a.a(getContext()).f13845c) ? false : true) {
            l lVar = this.f8096i;
            lVar.sendMessageDelayed(lVar.obtainMessage(0), 3000L);
        }
    }

    public void setDefaultMargin(int i6) {
        b(i6, getDefaultMarginSettingView());
    }

    public void setLayout(int i6) {
        setSettingViewLayout(i6);
        setSettingBtnLayout(i6);
    }

    public void setSettingBtnLayout(int i6) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.f8094e.getLayoutParams();
        layoutParams.gravity = 16;
        layoutParams.gravity = (i6 == 0 ? 5 : 3) | 16;
        this.f8094e.setLayoutParams(layoutParams);
    }

    public void setSettingViewLayout(int i6) {
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) getLayoutParams();
        layoutParams.addRule(i6 == 1 ? 11 : 9);
        if (i6 == 1) {
            layoutParams.rightMargin = getDefaultMarginSettingView();
        } else {
            layoutParams.leftMargin = getDefaultMarginSettingView();
        }
        setLayoutParams(layoutParams);
    }
}
