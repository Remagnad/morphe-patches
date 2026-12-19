package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends ViewGroup {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f952e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f953h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ActionMenuView f954i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public n f955j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f956k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public y0.j1 f957l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f958m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f959n;

    public b(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.actionModeStyle);
        this.f952e = new a(this);
        TypedValue typedValue = new TypedValue();
        if (!context.getTheme().resolveAttribute(R.attr.actionBarPopupTheme, typedValue, true) || typedValue.resourceId == 0) {
            this.f953h = context;
        } else {
            this.f953h = new ContextThemeWrapper(context, typedValue.resourceId);
        }
    }

    public static int c(View view, int i6, int i10) {
        view.measure(View.MeasureSpec.makeMeasureSpec(i6, Integer.MIN_VALUE), i10);
        return Math.max(0, (i6 - view.getMeasuredWidth()) - 0);
    }

    public static int d(int i6, int i10, int i11, View view, boolean z2) {
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int i12 = ((i11 - measuredHeight) / 2) + i10;
        if (z2) {
            view.layout(i6 - measuredWidth, i12, i6, measuredHeight + i12);
        } else {
            view.layout(i6, i12, i6 + measuredWidth, measuredHeight + i12);
        }
        return z2 ? -measuredWidth : measuredWidth;
    }

    public final y0.j1 e(int i6, long j10) {
        y0.j1 j1Var = this.f957l;
        if (j1Var != null) {
            j1Var.b();
        }
        a aVar = this.f952e;
        if (i6 != 0) {
            y0.j1 j1VarA = y0.y0.a(this);
            j1VarA.a(0.0f);
            j1VarA.c(j10);
            aVar.f946c.f957l = j1VarA;
            aVar.f945b = i6;
            j1VarA.d(aVar);
            return j1VarA;
        }
        if (getVisibility() != 0) {
            setAlpha(0.0f);
        }
        y0.j1 j1VarA2 = y0.y0.a(this);
        j1VarA2.a(1.0f);
        j1VarA2.c(j10);
        aVar.f946c.f957l = j1VarA2;
        aVar.f945b = i6;
        j1VarA2.d(aVar);
        return j1VarA2;
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, d.a.f8205a, R.attr.actionBarStyle, 0);
        setContentHeight(typedArrayObtainStyledAttributes.getLayoutDimension(13, 0));
        typedArrayObtainStyledAttributes.recycle();
        n nVar = this.f955j;
        if (nVar != null) {
            nVar.k();
        }
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.f959n = false;
        }
        if (!this.f959n) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.f959n = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.f959n = false;
        }
        return true;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f958m = false;
        }
        if (!this.f958m) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.f958m = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.f958m = false;
        }
        return true;
    }

    public abstract void setContentHeight(int i6);

    @Override // android.view.View
    public void setVisibility(int i6) {
        if (i6 != getVisibility()) {
            y0.j1 j1Var = this.f957l;
            if (j1Var != null) {
                j1Var.b();
            }
            super.setVisibility(i6);
        }
    }
}
