package com.honeyspace.ui.honeypots.folder.presentation;

import an.b;
import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.picker3.widget.SeslColorPicker;
import androidx.recyclerview.widget.a0;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.ui.common.util.BitmapUtils;
import com.sec.android.app.launcher.R;
import eb.e4;
import eb.r1;
import g1.l;
import gb.a;
import gi.k;
import hb.i0;
import i4.e;
import j.f;
import k9.c;
import mm.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFolderPalette extends LinearLayout implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f6807j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6808e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f6809h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public r1 f6810i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderPalette(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6808e = "OpenFolderPalette";
        this.f6809h = e.n(context, 15);
    }

    public static boolean c(int i6, i0 i0Var) {
        return (i0Var.S().supportThemeColor() && i6 < 5) || (i0Var.S().isNightModeTheme() && i6 == 0);
    }

    private final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.f6809h.getValue();
    }

    private final void setSelectBorder(i0 i0Var) {
        Drawable drawable = getResources().getDrawable(R.drawable.palette_color_button_border, null);
        int colorIndex = i0Var.S().getColorIndex(i0Var.f13085q);
        b it = c.X0(0, 6).iterator();
        while (it.f538i) {
            int iA = it.a();
            View childAt = getChildAt(iA);
            k.k(childAt, "null cannot be cast to non-null type android.widget.ImageView");
            ImageView imageView = (ImageView) childAt;
            if (colorIndex == iA) {
                imageView.setImageDrawable(drawable);
            } else if (colorIndex == -1 && iA == 5) {
                imageView.setImageDrawable(drawable);
            } else {
                imageView.setImageDrawable(null);
            }
        }
    }

    public final AnimatorSet a(bb.k kVar, boolean z2) {
        long j10;
        long j11;
        AnimatorSet animatorSet = new AnimatorSet();
        Animator[] animatorArr = new Animator[2];
        AnimatorSet animatorSet2 = new AnimatorSet();
        Property property = View.SCALE_X;
        float[] fArr = new float[2];
        fArr[0] = z2 ? 0.5f : 1.0f;
        fArr[1] = z2 ? 1.0f : 0.0f;
        ImageView imageView = kVar.f3698h;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) property, fArr);
        long j12 = 200;
        objectAnimatorOfFloat.setDuration(200L);
        objectAnimatorOfFloat.setInterpolator(a.f12108a);
        animatorSet2.play(objectAnimatorOfFloat);
        Property property2 = View.ALPHA;
        float[] fArr2 = new float[1];
        fArr2[0] = z2 ? 1.0f : 0.0f;
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) property2, fArr2);
        objectAnimatorOfFloat2.setDuration(100L);
        objectAnimatorOfFloat2.setInterpolator(a.f12110c);
        animatorSet2.play(objectAnimatorOfFloat2);
        animatorSet2.setStartDelay(100L);
        animatorArr[0] = animatorSet2;
        AnimatorSet animatorSet3 = new AnimatorSet();
        View root = kVar.getRoot();
        k.k(root, "null cannot be cast to non-null type android.view.ViewGroup");
        int childCount = ((ViewGroup) root).getChildCount() - 1;
        float f10 = getContext().getResources().getConfiguration().getLayoutDirection() == 1 ? -80.0f : 80.0f;
        b it = c.X0(0, childCount).iterator();
        while (it.f538i) {
            int iA = it.a();
            View childAt = getChildAt(iA);
            if (z2) {
                j10 = j12 / ((long) childCount);
                j11 = (childCount + 1) - iA;
            } else {
                j10 = childCount - (iA + 1);
                j11 = 15;
            }
            long j13 = j10 * j11;
            Property property3 = View.ALPHA;
            float[] fArr3 = new float[1];
            fArr3[0] = z2 ? 1.0f : 0.0f;
            ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(childAt, (Property<View, Float>) property3, fArr3);
            objectAnimatorOfFloat3.setStartDelay(j13);
            objectAnimatorOfFloat3.setInterpolator(new LinearInterpolator());
            animatorSet3.play(objectAnimatorOfFloat3);
            Property property4 = View.TRANSLATION_X;
            float[] fArr4 = new float[2];
            fArr4[0] = z2 ? f10 : 0.0f;
            fArr4[1] = z2 ? 0.0f : f10;
            ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(childAt, (Property<View, Float>) property4, fArr4);
            objectAnimatorOfFloat4.setStartDelay(j13);
            objectAnimatorOfFloat4.setInterpolator(z2 ? a.f12111d : a.f12112e);
            animatorSet3.play(objectAnimatorOfFloat4);
            animatorArr = animatorArr;
            j12 = 200;
        }
        Animator[] animatorArr2 = animatorArr;
        animatorSet3.setDuration(150L);
        animatorArr2[1] = animatorSet3;
        animatorSet.playSequentially(animatorArr2);
        animatorSet.addListener(new a0(2, this, z2));
        return animatorSet;
    }

    public final void b(i0 i0Var) {
        k.m(i0Var, "viewModel");
        b it = c.X0(0, 6).iterator();
        while (it.f538i) {
            int iA = it.a();
            View childAt = getChildAt(iA);
            if (childAt != null) {
                childAt.setOnClickListener(new com.honeyspace.search.plugin.honeyboard.a(this, childAt, iA, i0Var, 4));
                if (c(iA, i0Var)) {
                    e((ImageView) childAt, i0Var.S().getColor(iA));
                }
            }
        }
        setSelectBorder(i0Var);
    }

    public final void d(View view, int i6, i0 i0Var, boolean z2) {
        if (i0Var.s1(i6, z2, (12 & 4) != 0, false) && getAccessibilityUtils().isScreenReaderEnabled()) {
            CharSequence contentDescription = view.getContentDescription();
            view.announceForAccessibility(((Object) contentDescription) + " " + getContext().getString(R.string.selected));
        }
        setSelectBorder(i0Var);
        i0Var.G0(z2 ? 6 : i6, 1L);
        if (z2) {
            i0Var.H0(Color.alpha(i6) == 0 ? 0L : 1L);
        }
    }

    public final void e(ImageView imageView, int i6) {
        Resources resources = imageView.getResources();
        BitmapUtils bitmapUtils = BitmapUtils.INSTANCE;
        Resources resources2 = getContext().getResources();
        k.l(resources2, "context.resources");
        Bitmap bitmapCreateColoredBitmap = bitmapUtils.createColoredBitmap(resources2, R.drawable.folder_color, i6);
        Resources resources3 = getResources();
        k.l(resources3, "resources");
        imageView.setBackground(new BitmapDrawable(resources, c.x(bitmapCreateColoredBitmap, resources3, false)));
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [eb.q1] */
    public final void f(View view, i0 i0Var) {
        k.m(i0Var, "viewModel");
        Context context = getContext();
        k.l(context, "context");
        int i6 = i0Var.f13085q;
        final r1 r1Var = new r1(i6, context, new l(this, view, 4, i0Var));
        LogTagBuildersKt.info(r1Var, "show");
        final int i10 = 1;
        if (context instanceof Activity) {
            f fVar = new f(context, R.style.ColorPickerDialogTheme);
            final int i11 = 0;
            r2.b bVar = new r2.b(fVar, new r2.a() { // from class: eb.q1
                @Override // r2.a
                public final void b(int i12) {
                    int i13 = i11;
                    r1 r1Var2 = r1Var;
                    switch (i13) {
                        case 0:
                            gi.k.m(r1Var2, "this$0");
                            r1Var2.b(i12);
                            break;
                        default:
                            gi.k.m(r1Var2, "this$0");
                            r1Var2.b(i12);
                            break;
                    }
                }
            }, i6, r1Var.a(), true);
            bVar.create();
            Integer numValueOf = Integer.valueOf(i6);
            SeslColorPicker seslColorPicker = bVar.f21104m;
            seslColorPicker.getRecentColorInfo().f2929c = numValueOf;
            seslColorPicker.h();
            seslColorPicker.setOpacityBarEnabled(true);
            bVar.show();
            r1Var.f9544k = bVar;
        } else {
            e4 e4Var = new e4(new f(context, R.style.ColorPickerDialogTheme), new r2.a() { // from class: eb.q1
                @Override // r2.a
                public final void b(int i12) {
                    int i13 = i10;
                    r1 r1Var2 = r1Var;
                    switch (i13) {
                        case 0:
                            gi.k.m(r1Var2, "this$0");
                            r1Var2.b(i12);
                            break;
                        default:
                            gi.k.m(r1Var2, "this$0");
                            r1Var2.b(i12);
                            break;
                    }
                }
            }, i6, r1Var.a());
            e4Var.create();
            Integer numValueOf2 = Integer.valueOf(i6);
            SeslColorPicker seslColorPicker2 = e4Var.f21104m;
            seslColorPicker2.getRecentColorInfo().f2929c = numValueOf2;
            seslColorPicker2.h();
            seslColorPicker2.setOpacityBarEnabled(true);
            e4Var.show();
            r1Var.f9544k = e4Var;
        }
        this.f6810i = r1Var;
        i0Var.G0(6, 0L);
    }

    public final r1 getPicker() {
        return this.f6810i;
    }

    public final n getShowPaletteButtons() {
        int i6 = 0;
        for (Object obj : k9.a.B(this)) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            ((View) obj).setAlpha(1.0f);
            i6 = i10;
        }
        return n.f17980a;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6808e;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        return true;
    }

    public final void setPicker(r1 r1Var) {
        this.f6810i = r1Var;
    }
}
