package eb;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.util.Size;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n1 implements i1, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f9486e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewGroup f9487h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final hb.i0 f9488i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final IconView f9489j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final View f9490k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f9491l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public m1 f9492m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ImageView f9493n;

    public n1(Context context, ViewGroup viewGroup, hb.i0 i0Var, IconView iconView, View view) {
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        gi.k.m(i0Var, "viewModel");
        this.f9486e = context;
        this.f9487h = viewGroup;
        this.f9488i = i0Var;
        this.f9489j = iconView;
        this.f9490k = view;
        this.f9491l = new ArrayList();
    }

    @Override // eb.i1
    public final void b() {
        m();
    }

    @Override // eb.i1
    public void c(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "state");
        this.f9491l.clear();
        i(j10, z2);
        j(new y0.g1(4, this, honeyState), z2);
    }

    @Override // eb.i1
    public final void d(long j10, boolean z2) {
        this.f9491l.clear();
        i(j10, z2);
        j(new k1(z2, 0, this), z2);
    }

    @Override // eb.i1
    public final void destroy() {
        LogTagBuildersKt.info(this, "destroy");
        m();
        this.f9491l.clear();
    }

    @Override // eb.i1
    public final void e(float f10) {
        for (l1 l1Var : this.f9491l) {
            float f11 = 1.0f;
            float f12 = f10 > 1.0f ? 1.0f : f10;
            if (0.0f >= f12) {
                f12 = 0.0f;
            }
            m1 m1Var = l1Var.f9440b.f9492m;
            ValueAnimator valueAnimator = l1Var.f9439a;
            if (m1Var != null) {
                float duration = valueAnimator.getDuration();
                float f13 = m1Var.f9455e;
                float f14 = duration / f13;
                if (f14 > 1.0f) {
                    f14 = 1.0f;
                }
                float startDelay = (f12 / f14) - (valueAnimator.getStartDelay() > 0 ? valueAnimator.getStartDelay() / f13 : 0.0f);
                float f15 = 0.0f < startDelay ? startDelay : 0.0f;
                if (1.0f > f15) {
                    f11 = f15;
                }
            } else {
                f11 = f12;
            }
            valueAnimator.setCurrentFraction(f11);
        }
    }

    @Override // eb.i1
    public final void g() {
    }

    public final void h(cb.h hVar, Size size, int i6, int i10, int i11, int[] iArr, long j10, boolean z2) {
        int width;
        IconView iconView = this.f9489j;
        boolean horizontalStyle = iconView.getHorizontalStyle();
        int i12 = i11 / 2;
        if (horizontalStyle) {
            width = hVar.f4421o ? iconView.getPaddingEnd() : iconView.getPaddingStart();
        } else {
            width = (iconView.getWidth() - i11) / 2;
        }
        int height = horizontalStyle ? (iconView.getHeight() - i11) / 2 : iconView.getPaddingTop();
        int height2 = ((size.getHeight() / 2) - i12) + i10;
        float f10 = i11 * 1.0f;
        this.f9492m = new m1((iArr[0] - new int[]{((size.getWidth() / 2) - i12) + i6, height2}[0]) + width, (iArr[1] - height2) + height, f10 / size.getWidth(), f10 / size.getHeight(), j10, new Point((int) iconView.getX(), (int) iconView.getY()), z2 && this.f9488i.Y().isRunning(HoneySystemController.RunningTransition.CONTENT));
    }

    /* JADX WARN: Code duplicated, block: B:16:0x002f  */
    public final void i(long j10, final boolean z2) {
        IconView iconView = this.f9489j;
        if (z2) {
            l(j10, z2);
        } else {
            m1 m1Var = this.f9492m;
            boolean z3 = true;
            if (m1Var != null) {
                Point point = m1Var.f9456f;
                if (!((point == null || point.equals(new Point((int) iconView.getX(), (int) iconView.getY()))) ? false : true)) {
                    z3 = false;
                }
            }
            if (z3) {
                l(j10, z2);
            }
        }
        cb.h hVar = this.f9488i.H;
        if (hVar != null) {
            m();
            ImageView imageView = new ImageView(this.f9486e);
            this.f9493n = imageView;
            imageView.setScaleType(ImageView.ScaleType.FIT_XY);
            ImageView imageView2 = this.f9493n;
            if (imageView2 != null) {
                Drawable icon = iconView.getIcon();
                imageView2.setImageBitmap(icon != null ? k9.a.v0(icon, 0, 0, 7) : null);
            }
            this.f9487h.addView(this.f9493n, k(hVar));
        }
        final m1 m1Var2 = this.f9492m;
        ArrayList arrayList = this.f9491l;
        if (m1Var2 != null) {
            final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            final int i6 = 0;
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: eb.j1

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ n1 f9411h;

                {
                    this.f9411h = this;
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float animatedFraction;
                    float animatedFraction2;
                    float animatedFraction3;
                    float animatedFraction4;
                    int i10 = i6;
                    ValueAnimator valueAnimator2 = valueAnimatorOfFloat;
                    boolean z9 = z2;
                    m1 m1Var3 = m1Var2;
                    n1 n1Var = this.f9411h;
                    switch (i10) {
                        case 0:
                            gi.k.m(n1Var, "this$0");
                            gi.k.m(m1Var3, "$animInfo");
                            gi.k.m(valueAnimator, "it");
                            int i11 = m1Var3.f9451a;
                            if (z9) {
                                float f10 = i11;
                                animatedFraction3 = f10 - (valueAnimator2.getAnimatedFraction() * f10);
                            } else {
                                animatedFraction3 = i11 * valueAnimator2.getAnimatedFraction();
                            }
                            View view = n1Var.f9490k;
                            view.setTranslationX(animatedFraction3);
                            int i12 = m1Var3.f9452b;
                            if (z9) {
                                float f11 = i12;
                                animatedFraction4 = f11 - (valueAnimator2.getAnimatedFraction() * f11);
                            } else {
                                animatedFraction4 = i12 * valueAnimator2.getAnimatedFraction();
                            }
                            view.setTranslationY(animatedFraction4);
                            float f12 = m1Var3.f9453c;
                            view.setScaleX(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f12)) + f12 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f12)));
                            float f13 = m1Var3.f9454d;
                            view.setScaleY(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f13)) + f13 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f13)));
                            break;
                        default:
                            gi.k.m(n1Var, "this$0");
                            gi.k.m(m1Var3, "$animInfo");
                            gi.k.m(valueAnimator, "it");
                            ImageView imageView3 = n1Var.f9493n;
                            if (imageView3 != null) {
                                int i13 = m1Var3.f9451a;
                                if (z9) {
                                    float f14 = i13;
                                    animatedFraction = f14 - (valueAnimator2.getAnimatedFraction() * f14);
                                } else {
                                    animatedFraction = i13 * valueAnimator2.getAnimatedFraction();
                                }
                                imageView3.setTranslationX(animatedFraction);
                                int i14 = m1Var3.f9452b;
                                if (z9) {
                                    float f15 = i14;
                                    animatedFraction2 = f15 - (valueAnimator2.getAnimatedFraction() * f15);
                                } else {
                                    animatedFraction2 = i14 * valueAnimator2.getAnimatedFraction();
                                }
                                imageView3.setTranslationY(animatedFraction2);
                                float f16 = m1Var3.f9453c;
                                imageView3.setScaleX(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f16)) + f16 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f16)));
                                float f17 = m1Var3.f9454d;
                                imageView3.setScaleY(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f17)) + f17 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f17)));
                            }
                            break;
                    }
                }
            });
            valueAnimatorOfFloat.setInterpolator(gb.a.f12110c);
            valueAnimatorOfFloat.setDuration(350L);
            arrayList.add(new l1(this, valueAnimatorOfFloat));
        }
        final m1 m1Var3 = this.f9492m;
        if (m1Var3 != null) {
            final ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, 1.0f);
            final int i10 = 1;
            valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: eb.j1

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ n1 f9411h;

                {
                    this.f9411h = this;
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    float animatedFraction;
                    float animatedFraction2;
                    float animatedFraction3;
                    float animatedFraction4;
                    int i11 = i10;
                    ValueAnimator valueAnimator2 = valueAnimatorOfFloat2;
                    boolean z9 = z2;
                    m1 m1Var4 = m1Var3;
                    n1 n1Var = this.f9411h;
                    switch (i11) {
                        case 0:
                            gi.k.m(n1Var, "this$0");
                            gi.k.m(m1Var4, "$animInfo");
                            gi.k.m(valueAnimator, "it");
                            int i12 = m1Var4.f9451a;
                            if (z9) {
                                float f10 = i12;
                                animatedFraction3 = f10 - (valueAnimator2.getAnimatedFraction() * f10);
                            } else {
                                animatedFraction3 = i12 * valueAnimator2.getAnimatedFraction();
                            }
                            View view = n1Var.f9490k;
                            view.setTranslationX(animatedFraction3);
                            int i13 = m1Var4.f9452b;
                            if (z9) {
                                float f11 = i13;
                                animatedFraction4 = f11 - (valueAnimator2.getAnimatedFraction() * f11);
                            } else {
                                animatedFraction4 = i13 * valueAnimator2.getAnimatedFraction();
                            }
                            view.setTranslationY(animatedFraction4);
                            float f12 = m1Var4.f9453c;
                            view.setScaleX(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f12)) + f12 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f12)));
                            float f13 = m1Var4.f9454d;
                            view.setScaleY(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f13)) + f13 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f13)));
                            break;
                        default:
                            gi.k.m(n1Var, "this$0");
                            gi.k.m(m1Var4, "$animInfo");
                            gi.k.m(valueAnimator, "it");
                            ImageView imageView3 = n1Var.f9493n;
                            if (imageView3 != null) {
                                int i14 = m1Var4.f9451a;
                                if (z9) {
                                    float f14 = i14;
                                    animatedFraction = f14 - (valueAnimator2.getAnimatedFraction() * f14);
                                } else {
                                    animatedFraction = i14 * valueAnimator2.getAnimatedFraction();
                                }
                                imageView3.setTranslationX(animatedFraction);
                                int i15 = m1Var4.f9452b;
                                if (z9) {
                                    float f15 = i15;
                                    animatedFraction2 = f15 - (valueAnimator2.getAnimatedFraction() * f15);
                                } else {
                                    animatedFraction2 = i15 * valueAnimator2.getAnimatedFraction();
                                }
                                imageView3.setTranslationY(animatedFraction2);
                                float f16 = m1Var4.f9453c;
                                imageView3.setScaleX(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f16)) + f16 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f16)));
                                float f17 = m1Var4.f9454d;
                                imageView3.setScaleY(z9 ? (valueAnimator2.getAnimatedFraction() * (1.0f - f17)) + f17 : 1.0f - (valueAnimator2.getAnimatedFraction() * (1.0f - f17)));
                            }
                            break;
                    }
                }
            });
            valueAnimatorOfFloat2.setInterpolator(gb.a.f12110c);
            valueAnimatorOfFloat2.setDuration(350L);
            arrayList.add(new l1(this, valueAnimatorOfFloat2));
            ValueAnimator valueAnimatorOfFloat3 = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat3.addUpdateListener(new r8.c(this, z2, valueAnimatorOfFloat3));
            valueAnimatorOfFloat3.setInterpolator(gb.a.f12108a);
            valueAnimatorOfFloat3.setStartDelay(z2 ? 0L : 150L);
            valueAnimatorOfFloat3.setDuration(z2 ? 60L : 200L);
            arrayList.add(new l1(this, valueAnimatorOfFloat3));
        }
    }

    public final void j(ValueAnimator.AnimatorUpdateListener animatorUpdateListener, boolean z2) {
        ArrayList arrayList = this.f9491l;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.addUpdateListener(animatorUpdateListener);
        valueAnimatorOfFloat.setInterpolator(gb.a.f12108a);
        valueAnimatorOfFloat.setStartDelay(z2 ? 40L : 0L);
        valueAnimatorOfFloat.setDuration(200L);
        arrayList.add(new l1(this, valueAnimatorOfFloat));
    }

    public abstract FrameLayout.LayoutParams k(cb.h hVar);

    public abstract void l(long j10, boolean z2);

    public final void m() {
        ImageView imageView = this.f9493n;
        if (imageView != null) {
            ViewExtensionKt.removeFromParent(imageView);
        }
        this.f9493n = null;
    }
}
