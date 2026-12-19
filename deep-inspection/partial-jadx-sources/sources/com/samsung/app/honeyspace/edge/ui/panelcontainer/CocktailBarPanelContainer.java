package com.samsung.app.honeyspace.edge.ui.panelcontainer;

import al.b;
import android.content.Context;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.widget.b3;
import cl.d;
import dl.c;
import hi.a;
import wk.j;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarPanelContainer extends FrameLayout implements View.OnClickListener, View.OnTouchListener {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final boolean f8085j = a.P0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f8086e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public dl.a f8087h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b f8088i;

    public CocktailBarPanelContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f8086e = null;
        this.f8088i = new b(getContext());
        if (this.f8087h != null) {
            return;
        }
        this.f8087h = new dl.a(this);
        j jVarF = wk.a.f(getContext());
        jVarF.f25104d.add(this.f8087h);
    }

    public final void a(d dVar, d dVar2) {
        addView(dVar2);
        c(this.f8086e.f9094i);
        this.f8088i.e(this.f8086e.f9094i);
        if (f8085j) {
            Log.i("Edge.CocktailBarPanelContainer", "onAddItem : " + dVar.getLabel() + " ----> " + dVar2.getLabel() + " index : " + this.f8086e.f(dVar2));
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view) {
        if (view == null) {
            Log.e("Edge.CocktailBarPanelContainer", "addView - invalid child view");
            return;
        }
        if (view instanceof d) {
            ViewGroup.LayoutParams layoutParamsE = ((d) view).e();
            ViewGroup viewGroup = (ViewGroup) view.getParent();
            if (viewGroup == null) {
                super.addView(view, layoutParamsE);
            } else {
                if (equals(viewGroup)) {
                    return;
                }
                viewGroup.removeView(view);
                super.addView(view, layoutParamsE);
            }
        }
    }

    public final void b(String str, d dVar, d dVar2) {
        if (f8085j) {
            if (dVar == null) {
                Log.i("Edge.CocktailBarPanelContainer", "onRemoveItem : removePanel " + dVar2.getLabel());
                return;
            }
            StringBuilder sbT = e.t("onRemoveItem : ", str, " ");
            sbT.append(dVar.getLabel());
            sbT.append(" index : ");
            sbT.append(this.f8086e.f(dVar2));
            sbT.append(", removePanel : ");
            sbT.append(dVar2.getLabel());
            Log.i("Edge.CocktailBarPanelContainer", sbT.toString());
        }
    }

    public final void c(int i6) {
        this.f8086e.k(i6);
    }

    public c getAdapter() {
        return this.f8086e;
    }

    public d getCurrentPanelView() {
        return this.f8086e.b();
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        return false;
    }

    public void setAdapter(c cVar) {
        removeAllViews();
        this.f8086e = cVar;
        int i6 = cVar.f9094i;
        b bVar = this.f8088i;
        bVar.f518b = this;
        bVar.f519c = cVar;
        bVar.f520d = i6;
        if (i6 >= 0) {
            removeAllViews();
            d dVarG = this.f8086e.g(i6);
            if (dVarG == null) {
                Log.i("Edge.CocktailBarPanelContainer", "Panel view is null");
            } else {
                if (f8085j) {
                    StringBuilder sbF = b3.f("Show panel at ", i6, " - ");
                    sbF.append(dVarG.getLabel());
                    Log.i("Edge.CocktailBarPanelContainer", sbF.toString());
                }
                dVarG.setVisibility(0);
                dVarG.setTranslationX(0.0f);
                dVarG.setTranslationY(0.0f);
                dVarG.setScaleX(1.0f);
                dVarG.setScaleY(1.0f);
                dVarG.setAlpha(1.0f);
                addView(dVarG);
                dVarG.requestFocus();
            }
        }
        c cVar2 = bVar.f519c;
        if (cVar2 != null) {
            bVar.f520d = cVar2.f9094i;
        } else {
            bVar.f520d = 0.0f;
        }
        c(i6);
    }
}
