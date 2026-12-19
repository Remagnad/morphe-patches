package i7;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Bundle;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.util.Log;
import android.util.StateSet;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.Button;
import android.widget.LinearLayout;
import com.google.android.setupcompat.template.FooterActionButton;
import com.google.android.setupdesign.GlifLayout;
import com.sec.android.app.launcher.R;
import f.o;
import java.util.HashMap;
import java.util.concurrent.atomic.AtomicInteger;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class a implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f14084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ViewStub f14085b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f14086c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f14087d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f14088e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public LinearLayout f14089f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b f14090g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public b f14091h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f14092i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f14093j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f14094k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f14095l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f14096m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f14097n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f14098o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f14099p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final n f14100q;

    static {
        new AtomicInteger(1);
    }

    public a(GlifLayout glifLayout, AttributeSet attributeSet) {
        this.f14099p = false;
        n nVar = new n(24, (Object) null);
        this.f14100q = nVar;
        Context context = glifLayout.getContext();
        this.f14084a = context;
        this.f14085b = (ViewStub) glifLayout.findViewById(R.id.suc_layout_footer);
        this.f14086c = glifLayout.i();
        this.f14087d = glifLayout.h();
        this.f14088e = glifLayout.j();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, e7.f.f9241a, R.attr.sucLayoutTheme, 0);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(11, 0);
        this.f14094k = typedArrayObtainStyledAttributes.getDimensionPixelSize(10, dimensionPixelSize);
        this.f14095l = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, dimensionPixelSize);
        this.f14096m = typedArrayObtainStyledAttributes.getDimensionPixelSize(9, 0);
        this.f14097n = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, 0);
        this.f14098o = typedArrayObtainStyledAttributes.getColor(12, 0);
        int color = typedArrayObtainStyledAttributes.getColor(14, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(13, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(15, 0);
        typedArrayObtainStyledAttributes.recycle();
        j.a aVar = new j.a(context);
        if (resourceId2 != 0) {
            XmlResourceParser xml = context.getResources().getXml(resourceId2);
            try {
                b bVarA = aVar.a(xml);
                xml.close();
                s.r("setSecondaryButton");
                this.f14099p = false;
                c();
                h7.a aVar2 = h7.a.CONFIG_FOOTER_SECONDARY_BUTTON_BG_COLOR;
                f7.c cVar = new f7.c(e(bVarA, R.style.SucPartnerCustomizationButton_Secondary, aVar2), aVar2, h7.a.CONFIG_FOOTER_BUTTON_DISABLED_ALPHA, h7.a.CONFIG_FOOTER_BUTTON_DISABLED_BG_COLOR, h7.a.CONFIG_FOOTER_SECONDARY_BUTTON_DISABLED_TEXT_COLOR, d(bVarA.f14101e), h7.a.CONFIG_FOOTER_SECONDARY_BUTTON_TEXT_COLOR, h7.a.CONFIG_FOOTER_SECONDARY_BUTTON_MARGIN_START, h7.a.CONFIG_FOOTER_BUTTON_TEXT_SIZE, h7.a.CONFIG_FOOTER_BUTTON_MIN_HEIGHT, h7.a.CONFIG_FOOTER_BUTTON_FONT_FAMILY, h7.a.CONFIG_FOOTER_BUTTON_TEXT_STYLE, h7.a.CONFIG_FOOTER_BUTTON_RADIUS, h7.a.CONFIG_FOOTER_BUTTON_RIPPLE_COLOR_ALPHA);
                FooterActionButton footerActionButtonH = h(bVarA, cVar);
                this.f14093j = footerActionButtonH.getId();
                footerActionButtonH.setPrimaryButtonStyle(false);
                this.f14091h = bVarA;
                if (color != 0) {
                    HashMap map = c.f14108a;
                    footerActionButtonH.getBackground().mutate().setColorFilter(color, PorterDuff.Mode.SRC_ATOP);
                }
                this.f14089f.addView(footerActionButtonH);
                b();
                j(footerActionButtonH, cVar);
                k();
                nVar.f587h = ((String) nVar.f587h).equals("Unknown") ? "VisibleUsingXml" : (String) nVar.f587h;
            } catch (Throwable th2) {
                xml.close();
                throw th2;
            }
        }
        if (resourceId != 0) {
            XmlResourceParser xml2 = context.getResources().getXml(resourceId);
            try {
                b bVarA2 = aVar.a(xml2);
                xml2.close();
                l(bVarA2);
                nVar.f588i = ((String) nVar.f588i).equals("Unknown") ? "VisibleUsingXml" : (String) nVar.f588i;
            } catch (Throwable th3) {
                xml2.close();
                throw th3;
            }
        }
        c.f14108a.clear();
    }

    public static h7.a d(int i6) {
        switch (i6) {
            case 1:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_ADD_ANOTHER;
            case 2:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_CANCEL;
            case 3:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_CLEAR;
            case 4:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_DONE;
            case 5:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_NEXT;
            case 6:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_OPT_IN;
            case 7:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_SKIP;
            case 8:
                return h7.a.CONFIG_FOOTER_BUTTON_ICON_STOP;
            default:
                return null;
        }
    }

    public final void a() {
        LinearLayout linearLayoutC = c();
        View view = new View(this.f14084a);
        view.setLayoutParams(new LinearLayout.LayoutParams(0, 0, 1.0f));
        view.setVisibility(4);
        linearLayoutC.addView(view);
    }

    public final void b() {
        Button buttonF = f();
        Button buttonG = g();
        int i6 = 0;
        boolean z2 = buttonF != null && buttonF.getVisibility() == 0;
        boolean z3 = buttonG != null && buttonG.getVisibility() == 0;
        LinearLayout linearLayout = this.f14089f;
        if (linearLayout != null) {
            if (!z2 && !z3) {
                i6 = 8;
            }
            linearLayout.setVisibility(i6);
        }
    }

    public final LinearLayout c() {
        int iE;
        if (this.f14089f == null) {
            ViewStub viewStub = this.f14085b;
            if (viewStub == null) {
                throw new IllegalStateException("Footer stub is not found in this template");
            }
            Context context = this.f14084a;
            viewStub.setLayoutInflater(LayoutInflater.from(new ContextThemeWrapper(context, R.style.SucPartnerCustomizationButtonBar_Stackable)));
            viewStub.setLayoutResource(R.layout.suc_footer_button_bar);
            LinearLayout linearLayout = (LinearLayout) viewStub.inflate();
            this.f14089f = linearLayout;
            if (linearLayout != null) {
                linearLayout.setId(View.generateViewId());
                linearLayout.setPadding(this.f14096m, this.f14094k, this.f14097n, this.f14095l);
                if (i()) {
                    linearLayout.setGravity(8388629);
                }
            }
            LinearLayout linearLayout2 = this.f14089f;
            if (linearLayout2 != null && this.f14086c) {
                if (!this.f14088e) {
                    linearLayout2.setBackgroundColor(h7.c.a(context).c(context, h7.a.CONFIG_FOOTER_BAR_BG_COLOR));
                }
                h7.c cVarA = h7.c.a(context);
                h7.a aVar = h7.a.CONFIG_FOOTER_BUTTON_PADDING_TOP;
                if (cVarA.m(aVar)) {
                    this.f14094k = (int) h7.c.a(context).e(context, aVar, 0.0f);
                }
                h7.c cVarA2 = h7.c.a(context);
                h7.a aVar2 = h7.a.CONFIG_FOOTER_BUTTON_PADDING_BOTTOM;
                if (cVarA2.m(aVar2)) {
                    this.f14095l = (int) h7.c.a(context).e(context, aVar2, 0.0f);
                }
                h7.c cVarA3 = h7.c.a(context);
                h7.a aVar3 = h7.a.CONFIG_FOOTER_BAR_PADDING_START;
                if (cVarA3.m(aVar3)) {
                    this.f14096m = (int) h7.c.a(context).e(context, aVar3, 0.0f);
                }
                h7.c cVarA4 = h7.c.a(context);
                h7.a aVar4 = h7.a.CONFIG_FOOTER_BAR_PADDING_END;
                if (cVarA4.m(aVar4)) {
                    this.f14097n = (int) h7.c.a(context).e(context, aVar4, 0.0f);
                }
                linearLayout2.setPadding(this.f14096m, this.f14094k, this.f14097n, this.f14095l);
                h7.c cVarA5 = h7.c.a(context);
                h7.a aVar5 = h7.a.CONFIG_FOOTER_BAR_MIN_HEIGHT;
                if (cVarA5.m(aVar5) && (iE = (int) h7.c.a(context).e(context, aVar5, 0.0f)) > 0) {
                    linearLayout2.setMinimumHeight(iE);
                }
            }
        }
        return this.f14089f;
    }

    public final int e(b bVar, int i6, h7.a aVar) {
        int i10 = bVar.f14104j;
        boolean z2 = this.f14086c;
        if (i10 != 0 && !z2) {
            i6 = i10;
        }
        if (!z2) {
            return i6;
        }
        Context context = this.f14084a;
        return h7.c.a(context).c(context, aVar) == 0 ? R.style.SucPartnerCustomizationButton_Secondary : R.style.SucPartnerCustomizationButton_Primary;
    }

    public final Button f() {
        LinearLayout linearLayout = this.f14089f;
        if (linearLayout == null) {
            return null;
        }
        return (Button) linearLayout.findViewById(this.f14092i);
    }

    public final Button g() {
        LinearLayout linearLayout = this.f14089f;
        if (linearLayout == null) {
            return null;
        }
        return (Button) linearLayout.findViewById(this.f14093j);
    }

    public final FooterActionButton h(b bVar, f7.c cVar) {
        FooterActionButton footerActionButton = (FooterActionButton) LayoutInflater.from(new ContextThemeWrapper(this.f14084a, cVar.f10388n)).inflate(R.layout.suc_button, (ViewGroup) null, false);
        footerActionButton.setId(View.generateViewId());
        footerActionButton.setText(bVar.f14102h);
        footerActionButton.setOnClickListener(bVar);
        footerActionButton.setVisibility(bVar.f14103i);
        footerActionButton.setEnabled(true);
        footerActionButton.setFooterButton(bVar);
        bVar.f14106l = new o(footerActionButton.getId(), this);
        return footerActionButton;
    }

    public final boolean i() {
        Context context = this.f14084a;
        h7.c cVarA = h7.c.a(context);
        h7.a aVar = h7.a.CONFIG_FOOTER_BUTTON_ALIGNED_END;
        if (cVarA.m(aVar)) {
            return h7.c.a(context).b(context, aVar, false);
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00d1  */
    public final void j(FooterActionButton footerActionButton, f7.c cVar) {
        RippleDrawable rippleDrawable;
        float f10;
        GradientDrawable gradientDrawable;
        Drawable drawable;
        if (this.f14086c) {
            boolean z2 = footerActionButton.getId() == this.f14092i;
            c.f14108a.put(Integer.valueOf(footerActionButton.getId()), footerActionButton.getTextColors());
            h7.a aVar = cVar.f10378d;
            h7.a aVar2 = cVar.f10380f;
            boolean z3 = this.f14087d;
            Context context = this.f14084a;
            if (!z3) {
                if (footerActionButton.isEnabled()) {
                    int iC = h7.c.a(context).c(context, aVar2);
                    if (iC != 0) {
                        footerActionButton.setTextColor(ColorStateList.valueOf(iC));
                    }
                } else {
                    c.a(context, footerActionButton, aVar);
                }
                int iC2 = h7.c.a(context).c(context, cVar.f10375a);
                float fG = h7.c.a(context).g(context, cVar.f10376b);
                int iC3 = h7.c.a(context).c(context, cVar.f10377c);
                int[] iArr = {-16842910};
                int[] iArr2 = new int[0];
                if (iC2 != 0) {
                    if (fG <= 0.0f) {
                        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{android.R.attr.disabledAlpha});
                        float f11 = typedArrayObtainStyledAttributes.getFloat(0, 0.26f);
                        typedArrayObtainStyledAttributes.recycle();
                        fG = f11;
                    }
                    if (iC3 == 0) {
                        iC3 = iC2;
                    }
                    ColorStateList colorStateList = new ColorStateList(new int[][]{iArr, iArr2}, new int[]{Color.argb((int) (fG * 255.0f), Color.red(iC3), Color.green(iC3), Color.blue(iC3)), iC2});
                    footerActionButton.getBackground().mutate().setState(new int[0]);
                    footerActionButton.refreshDrawableState();
                    footerActionButton.setBackgroundTintList(colorStateList);
                }
            }
            int defaultColor = z3 ? footerActionButton.getTextColors().getDefaultColor() : h7.c.a(context).c(context, aVar2);
            float fG2 = h7.c.a(context).g(context, cVar.f10387m);
            Drawable background = footerActionButton.getBackground();
            if (background instanceof InsetDrawable) {
                rippleDrawable = (RippleDrawable) ((InsetDrawable) background).getDrawable();
            } else {
                rippleDrawable = background instanceof RippleDrawable ? (RippleDrawable) background : null;
            }
            if (rippleDrawable != null) {
                int[] iArr3 = {android.R.attr.state_pressed};
                int[] iArr4 = {android.R.attr.state_focused};
                int iArgb = Color.argb((int) (fG2 * 255.0f), Color.red(defaultColor), Color.green(defaultColor), Color.blue(defaultColor));
                rippleDrawable.setColor(new ColorStateList(new int[][]{iArr3, iArr4, StateSet.NOTHING}, new int[]{iArgb, iArgb, 0}));
            }
            ViewGroup.LayoutParams layoutParams = footerActionButton.getLayoutParams();
            h7.c cVarA = h7.c.a(context);
            h7.a aVar3 = cVar.f10381g;
            if (cVarA.m(aVar3) && (layoutParams instanceof ViewGroup.MarginLayoutParams)) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                f10 = 0.0f;
                marginLayoutParams.setMargins((int) h7.c.a(context).e(context, aVar3, 0.0f), marginLayoutParams.topMargin, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
            } else {
                f10 = 0.0f;
            }
            float fE = h7.c.a(context).e(context, cVar.f10382h, f10);
            if (fE > f10) {
                footerActionButton.setTextSize(0, fE);
            }
            h7.c cVarA2 = h7.c.a(context);
            h7.a aVar4 = cVar.f10383i;
            if (cVarA2.m(aVar4)) {
                float fE2 = h7.c.a(context).e(context, aVar4, f10);
                if (fE2 > f10) {
                    footerActionButton.setMinHeight((int) fE2);
                }
            }
            String strJ = h7.c.a(context).j(context, cVar.f10384j);
            h7.c cVarA3 = h7.c.a(context);
            h7.a aVar5 = cVar.f10385k;
            Typeface typefaceCreate = Typeface.create(strJ, cVarA3.m(aVar5) ? h7.c.a(context).h(context, aVar5) : 0);
            if (typefaceCreate != null) {
                footerActionButton.setTypeface(typefaceCreate);
            }
            float fE3 = h7.c.a(context).e(context, cVar.f10386l, 0.0f);
            Drawable background2 = footerActionButton.getBackground();
            if (background2 instanceof InsetDrawable) {
                gradientDrawable = (GradientDrawable) ((LayerDrawable) ((InsetDrawable) background2).getDrawable()).getDrawable(0);
            } else if (background2 instanceof RippleDrawable) {
                RippleDrawable rippleDrawable2 = (RippleDrawable) background2;
                gradientDrawable = rippleDrawable2.getDrawable(0) instanceof GradientDrawable ? (GradientDrawable) rippleDrawable2.getDrawable(0) : (GradientDrawable) ((InsetDrawable) rippleDrawable2.getDrawable(0)).getDrawable();
            } else {
                gradientDrawable = null;
            }
            if (gradientDrawable != null) {
                gradientDrawable.setCornerRadius(fE3);
            }
            h7.a aVar6 = cVar.f10379e;
            Drawable drawableF = aVar6 != null ? h7.c.a(context).f(context, aVar6) : null;
            if (drawableF != null) {
                drawableF.setBounds(0, 0, drawableF.getIntrinsicWidth(), drawableF.getIntrinsicHeight());
            }
            if (z2) {
                drawable = drawableF;
                drawableF = null;
            } else {
                drawable = null;
            }
            footerActionButton.setCompoundDrawablesRelative(drawableF, null, drawable, null);
            if (z3) {
                return;
            }
            if (!footerActionButton.isEnabled()) {
                c.a(context, footerActionButton, aVar);
                return;
            }
            int iC4 = h7.c.a(context).c(context, aVar2);
            if (iC4 != 0) {
                footerActionButton.setTextColor(ColorStateList.valueOf(iC4));
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:4:0x0017  */
    public final void k() {
        Bundle bundle;
        boolean z2;
        LinearLayout.LayoutParams layoutParams;
        LinearLayout.LayoutParams layoutParams2;
        LinearLayout linearLayoutC = c();
        View viewF = f();
        View viewG = g();
        linearLayoutC.removeAllViews();
        boolean z3 = this.f14099p;
        Context context = this.f14084a;
        if (z3) {
            h7.c.a(context);
            if (h7.c.f12789f == null) {
                try {
                    h7.c.f12789f = context.getContentResolver().call(h7.c.d(context), "isNeutralButtonStyleEnabled", (String) null, (Bundle) null);
                    bundle = h7.c.f12789f;
                    if (bundle == null && bundle.getBoolean("isNeutralButtonStyleEnabled", false)) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } catch (IllegalArgumentException | SecurityException unused) {
                    Log.w("c", "Neutral button style supporting status unknown; return as false.");
                    h7.c.f12789f = null;
                }
            } else {
                bundle = h7.c.f12789f;
                if (bundle == null) {
                    z2 = false;
                } else {
                    z2 = false;
                }
            }
        } else {
            z2 = false;
        }
        if ((context.getResources().getConfiguration().orientation == 2) && z2 && i()) {
            a();
        }
        if (viewG != null) {
            if (this.f14099p) {
                linearLayoutC.setPadding(linearLayoutC.getPaddingRight(), linearLayoutC.getPaddingTop(), linearLayoutC.getPaddingRight(), linearLayoutC.getPaddingBottom());
            }
            linearLayoutC.addView(viewG);
        }
        if (!i()) {
            a();
        }
        if (viewF != null) {
            linearLayoutC.addView(viewF);
        }
        if (viewF != null && viewG != null && z2) {
            viewF.measure(0, 0);
            int measuredWidth = viewF.getMeasuredWidth();
            viewG.measure(0, 0);
            int iMax = Math.max(measuredWidth, viewG.getMeasuredWidth());
            viewF.getLayoutParams().width = iMax;
            viewG.getLayoutParams().width = iMax;
            return;
        }
        if (viewF != null && (layoutParams2 = (LinearLayout.LayoutParams) viewF.getLayoutParams()) != null) {
            layoutParams2.width = -2;
            layoutParams2.weight = 0.0f;
            viewF.setLayoutParams(layoutParams2);
        }
        if (viewG == null || (layoutParams = (LinearLayout.LayoutParams) viewG.getLayoutParams()) == null) {
            return;
        }
        layoutParams.width = -2;
        layoutParams.weight = 0.0f;
        viewG.setLayoutParams(layoutParams);
    }

    public final void l(b bVar) {
        s.r("setPrimaryButton");
        c();
        h7.a aVar = h7.a.CONFIG_FOOTER_PRIMARY_BUTTON_BG_COLOR;
        f7.c cVar = new f7.c(e(bVar, R.style.SucPartnerCustomizationButton_Primary, aVar), aVar, h7.a.CONFIG_FOOTER_BUTTON_DISABLED_ALPHA, h7.a.CONFIG_FOOTER_BUTTON_DISABLED_BG_COLOR, h7.a.CONFIG_FOOTER_PRIMARY_BUTTON_DISABLED_TEXT_COLOR, d(bVar.f14101e), h7.a.CONFIG_FOOTER_PRIMARY_BUTTON_TEXT_COLOR, h7.a.CONFIG_FOOTER_PRIMARY_BUTTON_MARGIN_START, h7.a.CONFIG_FOOTER_BUTTON_TEXT_SIZE, h7.a.CONFIG_FOOTER_BUTTON_MIN_HEIGHT, h7.a.CONFIG_FOOTER_BUTTON_FONT_FAMILY, h7.a.CONFIG_FOOTER_BUTTON_TEXT_STYLE, h7.a.CONFIG_FOOTER_BUTTON_RADIUS, h7.a.CONFIG_FOOTER_BUTTON_RIPPLE_COLOR_ALPHA);
        FooterActionButton footerActionButtonH = h(bVar, cVar);
        this.f14092i = footerActionButtonH.getId();
        footerActionButtonH.setPrimaryButtonStyle(true);
        this.f14090g = bVar;
        int i6 = this.f14098o;
        if (i6 != 0) {
            HashMap map = c.f14108a;
            footerActionButtonH.getBackground().mutate().setColorFilter(i6, PorterDuff.Mode.SRC_ATOP);
        }
        this.f14089f.addView(footerActionButtonH);
        b();
        j(footerActionButtonH, cVar);
        k();
    }
}
