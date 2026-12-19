package m7;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.google.android.setupcompat.internal.TemplateLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class d implements i7.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TemplateLayout f17546a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f17547b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ImageView.ScaleType f17548c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Context f17549d;

    public d(TemplateLayout templateLayout, AttributeSet attributeSet) {
        ImageView imageViewA;
        ImageView imageViewA2;
        this.f17546a = templateLayout;
        Context context = templateLayout.getContext();
        this.f17549d = context;
        ImageView imageViewA3 = a();
        if (imageViewA3 != null) {
            this.f17547b = imageViewA3.getLayoutParams().height;
            this.f17548c = imageViewA3.getScaleType();
        } else {
            this.f17547b = 0;
            this.f17548c = null;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, k7.b.f16174f, R.attr.sudLayoutTheme, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        if (resourceId != 0 && (imageViewA2 = a()) != null) {
            imageViewA2.setImageResource(resourceId);
            imageViewA2.setVisibility(resourceId != 0 ? 0 : 8);
            int visibility = imageViewA2.getVisibility();
            if (((FrameLayout) templateLayout.findViewById(R.id.sud_layout_icon_container)) != null) {
                ((FrameLayout) templateLayout.findViewById(R.id.sud_layout_icon_container)).setVisibility(visibility);
            }
        }
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(2, false);
        ImageView imageViewA4 = a();
        if (imageViewA4 != null) {
            ViewGroup.LayoutParams layoutParams = imageViewA4.getLayoutParams();
            layoutParams.height = z2 ? imageViewA4.getMaxHeight() : this.f17547b;
            imageViewA4.setLayoutParams(layoutParams);
            imageViewA4.setScaleType(z2 ? ImageView.ScaleType.FIT_CENTER : this.f17548c);
        }
        int color = typedArrayObtainStyledAttributes.getColor(1, 0);
        if (color != 0 && (imageViewA = a()) != null) {
            imageViewA.setColorFilter(color);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final ImageView a() {
        return (ImageView) this.f17546a.findViewById(R.id.sud_layout_icon);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x008f  */
    public final void b() {
        int i6;
        int dimension;
        int i10;
        TemplateLayout templateLayout = this.f17546a;
        if (k9.a.t0(templateLayout)) {
            ImageView imageViewA = a();
            FrameLayout frameLayout = (FrameLayout) templateLayout.findViewById(R.id.sud_layout_icon_container);
            if (imageViewA == null || frameLayout == null) {
                return;
            }
            Context context = imageViewA.getContext();
            int iL = k9.a.L(context);
            if (iL != 0 && (imageViewA.getLayoutParams() instanceof FrameLayout.LayoutParams)) {
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) imageViewA.getLayoutParams();
                layoutParams.gravity = iL;
                imageViewA.setLayoutParams(layoutParams);
            }
            h7.c cVarA = h7.c.a(context);
            h7.a aVar = h7.a.CONFIG_ICON_SIZE;
            if (cVarA.m(aVar)) {
                imageViewA.getViewTreeObserver().addOnPreDrawListener(new k0.g(6, imageViewA));
                ViewGroup.LayoutParams layoutParams2 = imageViewA.getLayoutParams();
                layoutParams2.height = (int) h7.c.a(context).e(context, aVar, 0.0f);
                layoutParams2.width = -2;
                imageViewA.setScaleType(ImageView.ScaleType.FIT_CENTER);
                Drawable drawable = imageViewA.getDrawable();
                if (drawable == null || drawable.getIntrinsicWidth() <= drawable.getIntrinsicHeight() * 2 || (i10 = layoutParams2.height) <= (dimension = (int) context.getResources().getDimension(R.dimen.sud_horizontal_icon_height))) {
                    i6 = 0;
                } else {
                    i6 = i10 - dimension;
                    layoutParams2.height = dimension;
                }
            } else {
                i6 = 0;
            }
            ViewGroup.LayoutParams layoutParams3 = frameLayout.getLayoutParams();
            h7.c cVarA2 = h7.c.a(context);
            h7.a aVar2 = h7.a.CONFIG_ICON_MARGIN_TOP;
            if (cVarA2.m(aVar2) && (layoutParams3 instanceof ViewGroup.MarginLayoutParams)) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams3;
                marginLayoutParams.setMargins(marginLayoutParams.leftMargin, ((int) h7.c.a(context).e(context, aVar2, 0.0f)) + i6, marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
            }
        }
    }
}
