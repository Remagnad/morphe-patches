package com.google.android.setupdesign;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.v4;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.google.android.setupdesign.view.BottomScrollView;
import com.sec.android.app.launcher.R;
import e7.e;
import k7.b;
import m7.a;
import m7.c;
import m7.d;
import m7.f;
import m7.g;
import m7.i;

/* JADX INFO: loaded from: classes.dex */
public class GlifLayout extends e {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ColorStateList f5465q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f5466r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f5467s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public ColorStateList f5468t;

    public GlifLayout(Context context, AttributeSet attributeSet) {
        int iE;
        super(context, attributeSet);
        this.f5466r = true;
        this.f5467s = false;
        if (isInEditMode()) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, b.f16172d, R.attr.sudLayoutTheme, 0);
        this.f5467s = i() && typedArrayObtainStyledAttributes.getBoolean(4, false);
        f(c.class, new c(this, attributeSet));
        f(a.class, new a(this, attributeSet));
        f(d.class, new d(this, attributeSet));
        f(g.class, new g(this, attributeSet));
        f(f.class, new f(this));
        f(i.class, new i());
        ScrollView scrollView = getScrollView();
        if (scrollView != null) {
            if (scrollView instanceof BottomScrollView) {
            } else {
                Log.w("ScrollViewDelegate", "Cannot set non-BottomScrollView. Found=" + scrollView);
            }
        }
        ColorStateList colorStateList = typedArrayObtainStyledAttributes.getColorStateList(2);
        if (colorStateList != null) {
            setPrimaryColor(colorStateList);
        }
        if ((this.f5467s || (i() && h7.c.p(getContext()))) && !j()) {
            getRootView().setBackgroundColor(h7.c.a(getContext()).c(getContext(), h7.a.CONFIG_LAYOUT_BACKGROUND_COLOR));
        }
        View viewFindViewById = findViewById(R.id.sud_layout_content);
        if (viewFindViewById != null) {
            if (i()) {
                k9.a.d(viewFindViewById);
            }
            Context context2 = viewFindViewById.getContext();
            h7.c cVarA = h7.c.a(context2);
            h7.a aVar = h7.a.CONFIG_CONTENT_PADDING_TOP;
            boolean zM = cVarA.m(aVar);
            if (i() && zM && (iE = (int) h7.c.a(context2).e(context2, aVar, 0.0f)) != viewFindViewById.getPaddingTop()) {
                viewFindViewById.setPadding(viewFindViewById.getPaddingStart(), iE, viewFindViewById.getPaddingEnd(), viewFindViewById.getPaddingBottom());
            }
        }
        l();
        setBackgroundBaseColor(typedArrayObtainStyledAttributes.getColorStateList(0));
        setBackgroundPatterned(typedArrayObtainStyledAttributes.getBoolean(1, true));
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(3, 0);
        if (resourceId != 0) {
            ViewStub viewStub = (ViewStub) findViewById(R.id.sud_layout_sticky_header);
            viewStub.setLayoutResource(resourceId);
            viewStub.inflate();
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // e7.e, com.google.android.setupcompat.internal.TemplateLayout
    public final ViewGroup a(int i6) {
        if (i6 == 0) {
            i6 = R.id.sud_layout_content;
        }
        return super.a(i6);
    }

    @Override // com.google.android.setupcompat.internal.TemplateLayout
    public final View e(LayoutInflater layoutInflater, int i6) {
        if (i6 == 0) {
            i6 = R.layout.sud_glif_template;
        }
        return c(layoutInflater, R.style.SudThemeGlif_Light, i6);
    }

    public ColorStateList getBackgroundBaseColor() {
        return this.f5468t;
    }

    public CharSequence getDescriptionText() {
        TextView textViewA = ((a) b(a.class)).a();
        if (textViewA != null) {
            return textViewA.getText();
        }
        return null;
    }

    public TextView getDescriptionTextView() {
        return ((a) b(a.class)).a();
    }

    public ColorStateList getHeaderColor() {
        TextView textViewB = ((c) b(c.class)).b();
        if (textViewB != null) {
            return textViewB.getTextColors();
        }
        return null;
    }

    public CharSequence getHeaderText() {
        TextView textViewB = ((c) b(c.class)).b();
        if (textViewB != null) {
            return textViewB.getText();
        }
        return null;
    }

    public TextView getHeaderTextView() {
        return ((c) b(c.class)).b();
    }

    public Drawable getIcon() {
        ImageView imageViewA = ((d) b(d.class)).a();
        if (imageViewA != null) {
            return imageViewA.getDrawable();
        }
        return null;
    }

    public ColorStateList getPrimaryColor() {
        return this.f5465q;
    }

    public ScrollView getScrollView() {
        View viewFindViewById = findViewById(R.id.sud_scroll_view);
        if (viewFindViewById instanceof ScrollView) {
            return (ScrollView) viewFindViewById;
        }
        return null;
    }

    public final void k() {
        int defaultColor;
        if (findViewById(R.id.suc_layout_status) != null) {
            ColorStateList colorStateList = this.f5468t;
            if (colorStateList != null) {
                defaultColor = colorStateList.getDefaultColor();
            } else {
                ColorStateList colorStateList2 = this.f5465q;
                defaultColor = colorStateList2 != null ? colorStateList2.getDefaultColor() : 0;
            }
            ((i7.e) b(i7.e.class)).a(this.f5466r ? new k7.a(defaultColor) : new ColorDrawable(defaultColor));
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0066  */
    /* JADX WARN: Code duplicated, block: B:23:0x00c0  */
    public final void l() {
        int iE;
        int iE2;
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sud_glif_land_middle_horizontal_spacing);
        if (i()) {
            h7.c cVarA = h7.c.a(getContext());
            h7.a aVar = h7.a.CONFIG_LAND_MIDDLE_HORIZONTAL_SPACING;
            if (cVarA.m(aVar)) {
                dimensionPixelSize = (int) h7.c.a(getContext()).e(getContext(), aVar, 0.0f);
            }
        }
        View viewFindViewById = findViewById(R.id.sud_landscape_header_area);
        if (viewFindViewById != null) {
            if (i()) {
                h7.c cVarA2 = h7.c.a(getContext());
                h7.a aVar2 = h7.a.CONFIG_LAYOUT_MARGIN_END;
                if (cVarA2.m(aVar2)) {
                    iE2 = (int) h7.c.a(getContext()).e(getContext(), aVar2, 0.0f);
                } else {
                    TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(new int[]{R.attr.sudMarginEnd});
                    int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
                    typedArrayObtainStyledAttributes.recycle();
                    iE2 = dimensionPixelSize2;
                }
            } else {
                TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(new int[]{R.attr.sudMarginEnd});
                int dimensionPixelSize3 = typedArrayObtainStyledAttributes2.getDimensionPixelSize(0, 0);
                typedArrayObtainStyledAttributes2.recycle();
                iE2 = dimensionPixelSize3;
            }
            viewFindViewById.setPadding(viewFindViewById.getPaddingStart(), viewFindViewById.getPaddingTop(), (dimensionPixelSize / 2) - iE2, viewFindViewById.getPaddingBottom());
        }
        View viewFindViewById2 = findViewById(R.id.sud_landscape_content_area);
        if (viewFindViewById2 != null) {
            if (i()) {
                h7.c cVarA3 = h7.c.a(getContext());
                h7.a aVar3 = h7.a.CONFIG_LAYOUT_MARGIN_START;
                if (cVarA3.m(aVar3)) {
                    iE = (int) h7.c.a(getContext()).e(getContext(), aVar3, 0.0f);
                } else {
                    TypedArray typedArrayObtainStyledAttributes3 = getContext().obtainStyledAttributes(new int[]{R.attr.sudMarginStart});
                    int dimensionPixelSize4 = typedArrayObtainStyledAttributes3.getDimensionPixelSize(0, 0);
                    typedArrayObtainStyledAttributes3.recycle();
                    iE = dimensionPixelSize4;
                }
            } else {
                TypedArray typedArrayObtainStyledAttributes4 = getContext().obtainStyledAttributes(new int[]{R.attr.sudMarginStart});
                int dimensionPixelSize5 = typedArrayObtainStyledAttributes4.getDimensionPixelSize(0, 0);
                typedArrayObtainStyledAttributes4.recycle();
                iE = dimensionPixelSize5;
            }
            viewFindViewById2.setPadding(viewFindViewById != null ? (dimensionPixelSize / 2) - iE : 0, viewFindViewById2.getPaddingTop(), viewFindViewById2.getPaddingEnd(), viewFindViewById2.getPaddingBottom());
        }
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        ((d) b(d.class)).b();
        c cVar = (c) b(c.class);
        TemplateLayout templateLayout = cVar.f17540a;
        TextView textView = (TextView) templateLayout.findViewById(R.id.suc_layout_title);
        if (k9.a.t0(templateLayout)) {
            View viewFindViewById = templateLayout.findViewById(R.id.sud_layout_header);
            k9.a.d(viewFindViewById);
            if (textView != null) {
                t5.f.g(textView, new v4(h7.a.CONFIG_HEADER_TEXT_COLOR, null, h7.a.CONFIG_HEADER_TEXT_SIZE, h7.a.CONFIG_HEADER_FONT_FAMILY, null, h7.a.CONFIG_HEADER_TEXT_MARGIN_TOP, h7.a.CONFIG_HEADER_TEXT_MARGIN_BOTTOM, k9.a.L(textView.getContext())));
            }
            ViewGroup viewGroup = (ViewGroup) viewFindViewById;
            if (viewGroup != null) {
                Context context = viewGroup.getContext();
                viewGroup.setBackgroundColor(h7.c.a(context).c(context, h7.a.CONFIG_HEADER_AREA_BACKGROUND_COLOR));
                h7.c cVarA = h7.c.a(context);
                h7.a aVar = h7.a.CONFIG_HEADER_CONTAINER_MARGIN_BOTTOM;
                if (cVarA.m(aVar)) {
                    ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
                    if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, marginLayoutParams.topMargin, marginLayoutParams.rightMargin, (int) h7.c.a(context).e(context, aVar, 0.0f));
                        viewGroup.setLayoutParams(layoutParams);
                    }
                }
            }
        }
        cVar.c();
        if (cVar.f17541b) {
            cVar.a(textView);
        }
        TemplateLayout templateLayout2 = ((a) b(a.class)).f17537a;
        TextView textView2 = (TextView) templateLayout2.findViewById(R.id.sud_layout_subtitle);
        h7.a aVar2 = h7.a.CONFIG_DESCRIPTION_LINK_FONT_FAMILY;
        h7.a aVar3 = h7.a.CONFIG_DESCRIPTION_FONT_FAMILY;
        h7.a aVar4 = h7.a.CONFIG_DESCRIPTION_TEXT_SIZE;
        h7.a aVar5 = h7.a.CONFIG_DESCRIPTION_LINK_TEXT_COLOR;
        h7.a aVar6 = h7.a.CONFIG_DESCRIPTION_TEXT_COLOR;
        if (textView2 != null && k9.a.t0(templateLayout2)) {
            t5.f.g(textView2, new v4(aVar6, aVar5, aVar4, aVar3, aVar2, h7.a.CONFIG_DESCRIPTION_TEXT_MARGIN_TOP, h7.a.CONFIG_DESCRIPTION_TEXT_MARGIN_BOTTOM, k9.a.L(textView2.getContext())));
        }
        g gVar = (g) b(g.class);
        ProgressBar progressBarA = gVar.a();
        if (gVar.f17552b && progressBarA != null) {
            TemplateLayout templateLayout3 = gVar.f17551a;
            boolean z2 = false;
            if (templateLayout3 instanceof GlifLayout) {
                GlifLayout glifLayout = (GlifLayout) templateLayout3;
                if (glifLayout.f5467s || (glifLayout.i() && h7.c.p(glifLayout.getContext()))) {
                    z2 = true;
                }
            }
            if (z2) {
                Context context2 = progressBarA.getContext();
                ViewGroup.LayoutParams layoutParams2 = progressBarA.getLayoutParams();
                if (layoutParams2 instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
                    int iE = marginLayoutParams2.topMargin;
                    h7.c cVarA2 = h7.c.a(context2);
                    h7.a aVar7 = h7.a.CONFIG_PROGRESS_BAR_MARGIN_TOP;
                    if (cVarA2.m(aVar7)) {
                        iE = (int) h7.c.a(context2).e(context2, aVar7, context2.getResources().getDimension(R.dimen.sud_progress_bar_margin_top));
                    }
                    int iE2 = marginLayoutParams2.bottomMargin;
                    h7.c cVarA3 = h7.c.a(context2);
                    h7.a aVar8 = h7.a.CONFIG_PROGRESS_BAR_MARGIN_BOTTOM;
                    if (cVarA3.m(aVar8)) {
                        iE2 = (int) h7.c.a(context2).e(context2, aVar8, context2.getResources().getDimension(R.dimen.sud_progress_bar_margin_bottom));
                    }
                    if (iE != marginLayoutParams2.topMargin || iE2 != marginLayoutParams2.bottomMargin) {
                        marginLayoutParams2.setMargins(marginLayoutParams2.leftMargin, iE, marginLayoutParams2.rightMargin, iE2);
                    }
                }
            } else {
                Context context3 = progressBarA.getContext();
                ViewGroup.LayoutParams layoutParams3 = progressBarA.getLayoutParams();
                if (layoutParams3 instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams marginLayoutParams3 = (ViewGroup.MarginLayoutParams) layoutParams3;
                    marginLayoutParams3.setMargins(marginLayoutParams3.leftMargin, (int) context3.getResources().getDimension(R.dimen.sud_progress_bar_margin_top), marginLayoutParams3.rightMargin, (int) context3.getResources().getDimension(R.dimen.sud_progress_bar_margin_bottom));
                }
            }
        }
        TextView textView3 = (TextView) findViewById(R.id.sud_layout_description);
        if (textView3 != null) {
            if (this.f5467s) {
                t5.f.g(textView3, new v4(aVar6, aVar5, aVar4, aVar3, aVar2, null, null, k9.a.L(textView3.getContext())));
            } else if (i()) {
                v4 v4Var = new v4(null, null, null, null, null, null, null, k9.a.L(textView3.getContext()));
                t5.f.h(textView3, v4Var);
                textView3.setGravity(v4Var.f1337b);
            }
        }
    }

    public void setBackgroundBaseColor(ColorStateList colorStateList) {
        this.f5468t = colorStateList;
        k();
    }

    public void setBackgroundPatterned(boolean z2) {
        this.f5466r = z2;
        k();
    }

    public void setDescriptionText(int i6) {
        a aVar = (a) b(a.class);
        TextView textViewA = aVar.a();
        if (textViewA == null || i6 == 0) {
            Log.w("DescriptionMixin", "Fail to set text due to either invalid resource id or text view not found.");
            return;
        }
        textViewA.setText(i6);
        TextView textViewA2 = aVar.a();
        if (textViewA2 != null) {
            textViewA2.setVisibility(0);
        }
    }

    public void setHeaderColor(ColorStateList colorStateList) {
        TextView textViewB = ((c) b(c.class)).b();
        if (textViewB != null) {
            textViewB.setTextColor(colorStateList);
        }
    }

    public void setHeaderText(int i6) {
        c cVar = (c) b(c.class);
        TextView textViewB = cVar.b();
        if (textViewB != null) {
            if (cVar.f17541b) {
                cVar.a(textViewB);
            }
            textViewB.setText(i6);
        }
    }

    public void setIcon(Drawable drawable) {
        d dVar = (d) b(d.class);
        ImageView imageViewA = dVar.a();
        if (imageViewA != null) {
            if (drawable != null) {
                drawable.applyTheme(dVar.f17549d.getTheme());
            }
            imageViewA.setImageDrawable(drawable);
            imageViewA.setVisibility(drawable != null ? 0 : 8);
            int visibility = imageViewA.getVisibility();
            TemplateLayout templateLayout = dVar.f17546a;
            if (((FrameLayout) templateLayout.findViewById(R.id.sud_layout_icon_container)) != null) {
                ((FrameLayout) templateLayout.findViewById(R.id.sud_layout_icon_container)).setVisibility(visibility);
            }
            dVar.b();
        }
    }

    public void setLandscapeHeaderAreaVisible(boolean z2) {
        View viewFindViewById = findViewById(R.id.sud_landscape_header_area);
        if (viewFindViewById == null) {
            return;
        }
        if (z2) {
            viewFindViewById.setVisibility(0);
        } else {
            viewFindViewById.setVisibility(8);
        }
        l();
    }

    public void setPrimaryColor(ColorStateList colorStateList) {
        this.f5465q = colorStateList;
        k();
        g gVar = (g) b(g.class);
        gVar.f17553c = colorStateList;
        ProgressBar progressBarA = gVar.a();
        if (progressBarA != null) {
            progressBarA.setIndeterminateTintList(colorStateList);
            progressBarA.setProgressBackgroundTintList(colorStateList);
        }
    }

    public void setProgressBarShown(boolean z2) {
        ((g) b(g.class)).b(z2);
    }

    public void setHeaderText(CharSequence charSequence) {
        c cVar = (c) b(c.class);
        TextView textViewB = cVar.b();
        if (textViewB != null) {
            if (cVar.f17541b) {
                cVar.a(textViewB);
            }
            textViewB.setText(charSequence);
        }
    }

    public void setDescriptionText(CharSequence charSequence) {
        a aVar = (a) b(a.class);
        TextView textViewA = aVar.a();
        if (textViewA != null) {
            textViewA.setText(charSequence);
            TextView textViewA2 = aVar.a();
            if (textViewA2 != null) {
                textViewA2.setVisibility(0);
            }
        }
    }
}
