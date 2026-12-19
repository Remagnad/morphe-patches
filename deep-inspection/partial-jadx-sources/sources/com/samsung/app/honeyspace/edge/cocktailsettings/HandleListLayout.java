package com.samsung.app.honeyspace.edge.cocktailsettings;

import android.content.ContentValues;
import android.content.Context;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import gi.k;
import hk.y;
import k9.c;
import n0.f;
import qj.d;
import xj.a;

/* JADX INFO: loaded from: classes2.dex */
public class HandleListLayout extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public View f7872e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f7873h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f7874i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f7875j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f7876k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f7877l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f7878m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7879n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f7880o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f7881p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f7882q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f7883r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public d f7884s;

    public HandleListLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00f0  */
    public final boolean a(MotionEvent motionEvent) {
        boolean z2;
        if (getVisibility() == 8) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action == 0) {
            View view = this.f7872e;
            if (view == null) {
                z2 = false;
            } else {
                int[] iArr = new int[2];
                View viewFindViewById = this.f7879n == 0 ? view.findViewById(R.id.move_left_icon_container) : view.findViewById(R.id.move_right_icon_container);
                viewFindViewById.getLocationOnScreen(iArr);
                int i6 = iArr[0];
                if (new Rect(i6, iArr[1], viewFindViewById.getWidth() + i6, viewFindViewById.getHeight() + iArr[1]).contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            this.f7880o = z2;
            if (z2) {
                this.f7874i = (int) motionEvent.getRawY();
                this.f7877l = (int) ((this.f7876k / 2.0f) + 0.5f);
                int translationY = (int) this.f7872e.getTranslationY();
                this.f7873h = translationY;
                this.f7875j = translationY + this.f7877l;
                d();
                return true;
            }
        } else if (action != 1) {
            if (action == 2 && this.f7880o) {
                setHandlePos((((int) motionEvent.getRawY()) - this.f7874i) + this.f7873h + this.f7877l);
                return true;
            }
        } else if (this.f7880o) {
            int iB0 = c.b0(getContext(), this.f7875j, this.f7876k);
            if (iB0 != this.f7875j) {
                setHandlePos(iB0);
            }
            d dVar = this.f7884s;
            if (dVar != null) {
                HandleSettings handleSettings = (HandleSettings) ((f) dVar).f17989h;
                if (iB0 != handleSettings.f7890l) {
                    handleSettings.f7892n = iB0;
                    handleSettings.f7903z = y.o(handleSettings.getBaseContext(), handleSettings.f7892n);
                    Context applicationContext = handleSettings.getApplicationContext();
                    float f10 = handleSettings.f7903z;
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("handler_pos", Float.valueOf(f10));
                    applicationContext.getContentResolver().insert(EdgeSettingProvider.f8067h, contentValues);
                    handleSettings.f7890l = handleSettings.f7892n;
                }
            }
            View viewFindViewWithTag = findViewWithTag("handle");
            if (viewFindViewWithTag != null) {
                viewFindViewWithTag.setVisibility(0);
            }
            c();
            setHandleColor(this.f7881p);
            k.P(getContext(), SALoggingId.EdgeHandleSettings.SCREEN_ID, SALoggingId.EdgeHandleSettings.POSITION, (long) y.o(getContext(), this.f7875j));
            return true;
        }
        return false;
    }

    public final void b(View view, int i6, int i10, int i11, int i12, int i13) {
        this.f7879n = i6;
        this.f7872e = view;
        this.f7876k = i12;
        this.f7882q = y.c(getContext());
        Context context = getContext();
        this.f7883r = y.f(context) + y.a(context);
        this.f7872e.getLayoutParams().height = this.f7876k;
        setHandlePos(i10);
        setHandleTransparency(i11);
        setHandleWidth(i13);
    }

    public final void c() {
        View viewFindViewWithTag = findViewWithTag("handle");
        Drawable drawable = this.f7879n == 0 ? getResources().getDrawable(R.drawable.edge_screen_handler_bg_l, null) : getResources().getDrawable(R.drawable.edge_screen_handler_bg_r, null);
        if (viewFindViewWithTag == null || drawable == null) {
            return;
        }
        viewFindViewWithTag.setBackground(drawable);
        viewFindViewWithTag.setAlpha((100 - this.f7878m) / 100.0f);
    }

    public final void d() {
        View viewFindViewWithTag = findViewWithTag("handle");
        if (this.f7878m != 100) {
            return;
        }
        Drawable drawable = this.f7879n == 0 ? getResources().getDrawable(R.drawable.edge_handler_stroke_left, null) : getResources().getDrawable(R.drawable.edge_handler_stroke_right, null);
        if (viewFindViewWithTag == null || drawable == null) {
            return;
        }
        viewFindViewWithTag.setBackground(drawable);
        viewFindViewWithTag.setAlpha(1.0f);
    }

    public int getHandlePos() {
        return this.f7875j;
    }

    public void setHandleColor(int i6) {
        View viewFindViewWithTag;
        if (!a.f25719e || (viewFindViewWithTag = findViewWithTag("handle")) == null || viewFindViewWithTag.getBackground() == null) {
            return;
        }
        viewFindViewWithTag.getBackground().setColorFilter(i6, PorterDuff.Mode.SRC_IN);
        this.f7881p = i6;
    }

    public void setHandlePos(int i6) {
        this.f7875j = i6;
        View view = this.f7872e;
        if (view == null) {
            return;
        }
        int i10 = this.f7876k;
        int i11 = (int) ((i10 / 2.0f) + 0.5f);
        int i12 = this.f7883r;
        int i13 = (i6 - i11) + i12;
        if (i13 < i12) {
            this.f7875j = i11;
            view.setTranslationY(0.0f);
            return;
        }
        int i14 = this.f7882q;
        if (i13 <= (i12 + i14) - i10) {
            view.setTranslationY(i6 - i11);
        } else {
            this.f7875j = i14 - i11;
            view.setTranslationY(i14 - i10);
        }
    }

    public void setHandlePosListener(d dVar) {
        this.f7884s = dVar;
    }

    public void setHandleSize(int i6) {
        this.f7876k = i6;
        ViewGroup.LayoutParams layoutParams = this.f7872e.getLayoutParams();
        int i10 = this.f7876k;
        layoutParams.height = i10;
        int i11 = (int) ((i10 / 2.0f) + 0.5f);
        this.f7872e.setTranslationY(this.f7875j - i11);
        this.f7872e.setLayoutParams(layoutParams);
        if (this.f7875j - i11 < 0) {
            setHandlePos(i11);
        }
        int i12 = this.f7875j + i11;
        int i13 = this.f7882q;
        if (i12 > i13) {
            setHandlePos(i13 - i11);
        }
    }

    public void setHandleTransparency(int i6) {
        this.f7878m = i6;
        View viewFindViewWithTag = findViewWithTag("handle");
        if (viewFindViewWithTag != null) {
            viewFindViewWithTag.setAlpha((100 - this.f7878m) / 100.0f);
        }
    }

    public void setHandleWidth(int i6) {
        View viewFindViewById;
        View viewFindViewById2;
        int iQ = c.Q(getContext(), i6);
        if (this.f7879n == 0) {
            viewFindViewById = this.f7872e.findViewById(R.id.handle_left_bg);
            viewFindViewById2 = this.f7872e.findViewById(R.id.handle_left_stroke);
        } else {
            viewFindViewById = this.f7872e.findViewById(R.id.handle_right_bg);
            viewFindViewById2 = this.f7872e.findViewById(R.id.handle_right_stroke);
        }
        viewFindViewById.getLayoutParams().width = iQ;
        viewFindViewById2.getLayoutParams().width = iQ;
        this.f7872e.setLayoutParams(this.f7872e.getLayoutParams());
    }
}
