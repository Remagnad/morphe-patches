package com.honeyspace.ui.honeypots.tasklist.presentation;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;
import androidx.constraintlayout.widget.Guideline;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.sec.android.app.launcher.R;
import de.a;
import gi.k;
import ie.a1;
import ie.z0;
import je.b;
import mm.f;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskListContainerView extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f7280q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7281e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7282h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7283i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public View f7284j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f7285k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f7286l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f7287m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f7288n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f7289o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f7290p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskListContainerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7281e = "TaskListContainerView";
        this.f7282h = k.G(new a1(context, 1));
        this.f7283i = k.G(new a1(context, 0));
        this.f7289o = ViewConfiguration.get(context).getScaledTouchSlop();
    }

    private final RecentStyler getStyler() {
        return (RecentStyler) this.f7283i.getValue();
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f7282h.getValue();
    }

    public final void a(MotionEvent motionEvent) {
        View view;
        k.m(motionEvent, "ev");
        int action = motionEvent.getAction();
        final int i6 = 0;
        if (action == 0) {
            this.f7287m = motionEvent.getY();
            this.f7290p = false;
            return;
        }
        final int i10 = 1;
        if (action != 2) {
            if (action == 3 && this.f7290p) {
                this.f7290p = false;
                float[] fArr = new float[2];
                View view2 = this.f7286l;
                if (view2 == null) {
                    k.Z("animateView");
                    throw null;
                }
                fArr[0] = view2.getTranslationY();
                fArr[1] = 0.0f;
                ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fArr);
                valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: ie.y0

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ TaskListContainerView f14528h;

                    {
                        this.f14528h = this;
                    }

                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        int i11 = i6;
                        TaskListContainerView taskListContainerView = this.f14528h;
                        switch (i11) {
                            case 0:
                                int i12 = TaskListContainerView.f7280q;
                                gi.k.m(taskListContainerView, "this$0");
                                gi.k.m(valueAnimator, "it");
                                View view3 = taskListContainerView.f7286l;
                                if (view3 == null) {
                                    gi.k.Z("animateView");
                                    throw null;
                                }
                                Object animatedValue = valueAnimator.getAnimatedValue();
                                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                                view3.setTranslationY(((Float) animatedValue).floatValue());
                                return;
                            default:
                                int i13 = TaskListContainerView.f7280q;
                                gi.k.m(taskListContainerView, "this$0");
                                gi.k.m(valueAnimator, "it");
                                View view4 = taskListContainerView.f7286l;
                                if (view4 == null) {
                                    gi.k.Z("animateView");
                                    throw null;
                                }
                                Object animatedValue2 = valueAnimator.getAnimatedValue();
                                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                                ViewExtensionKt.setScale(view4, ((Float) animatedValue2).floatValue());
                                return;
                        }
                    }
                });
                valueAnimatorOfFloat.addListener(new z0(this, i6));
                float[] fArr2 = new float[2];
                View view3 = this.f7286l;
                if (view3 == null) {
                    k.Z("animateView");
                    throw null;
                }
                fArr2[0] = ViewExtensionKt.getScale(view3);
                fArr2[1] = 1.0f;
                ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(fArr2);
                valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: ie.y0

                    /* JADX INFO: renamed from: h, reason: collision with root package name */
                    public final /* synthetic */ TaskListContainerView f14528h;

                    {
                        this.f14528h = this;
                    }

                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        int i11 = i10;
                        TaskListContainerView taskListContainerView = this.f14528h;
                        switch (i11) {
                            case 0:
                                int i12 = TaskListContainerView.f7280q;
                                gi.k.m(taskListContainerView, "this$0");
                                gi.k.m(valueAnimator, "it");
                                View view4 = taskListContainerView.f7286l;
                                if (view4 == null) {
                                    gi.k.Z("animateView");
                                    throw null;
                                }
                                Object animatedValue = valueAnimator.getAnimatedValue();
                                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                                view4.setTranslationY(((Float) animatedValue).floatValue());
                                return;
                            default:
                                int i13 = TaskListContainerView.f7280q;
                                gi.k.m(taskListContainerView, "this$0");
                                gi.k.m(valueAnimator, "it");
                                View view5 = taskListContainerView.f7286l;
                                if (view5 == null) {
                                    gi.k.Z("animateView");
                                    throw null;
                                }
                                Object animatedValue2 = valueAnimator.getAnimatedValue();
                                gi.k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                                ViewExtensionKt.setScale(view5, ((Float) animatedValue2).floatValue());
                                return;
                        }
                    }
                });
                valueAnimatorOfFloat2.addListener(new z0(this, i10));
                AnimatorSet animatorSet = new AnimatorSet();
                animatorSet.playTogether(valueAnimatorOfFloat, valueAnimatorOfFloat2);
                animatorSet.setInterpolator(b.f15506i);
                animatorSet.setDuration(100L);
                animatorSet.start();
                return;
            }
            return;
        }
        if (!this.f7290p) {
            if (Math.abs(motionEvent.getY() - this.f7287m) > this.f7289o) {
                this.f7290p = true;
                View view4 = this.f7285k;
                if (view4 == null) {
                    k.Z("emptyMessageView");
                    throw null;
                }
                if (view4.getVisibility() == 0) {
                    view = this.f7285k;
                    if (view == null) {
                        k.Z("emptyMessageView");
                        throw null;
                    }
                } else {
                    view = this.f7284j;
                    if (view == null) {
                        k.Z("recentsView");
                        throw null;
                    }
                }
                this.f7286l = view;
                RectF listSceneSize = getStyler().getRecent().getValue().getListSceneSize();
                float width = getWindowBounds().getWidth() / listSceneSize.width();
                float height = getWindowBounds().getHeight() / listSceneSize.height();
                if (width > height) {
                    width = height;
                }
                this.f7288n = width;
                return;
            }
            return;
        }
        float y2 = motionEvent.getY() - this.f7287m;
        if (this.f7290p) {
            float fMin = Math.min(0.0f, y2);
            float progress = 1.0f - ((this.f7288n - 1) * RangeMapperUtils.INSTANCE.getProgress(fMin, 0.0f, getWindowBounds().getHeight()));
            View view5 = this.f7286l;
            if (view5 == null) {
                k.Z("animateView");
                throw null;
            }
            View view6 = this.f7284j;
            if (view6 == null) {
                k.Z("recentsView");
                throw null;
            }
            if (k.d(view5, view6)) {
                View view7 = this.f7286l;
                if (view7 == null) {
                    k.Z("animateView");
                    throw null;
                }
                view7.setTranslationY((fMin / 5.0f) * progress);
            }
            View view8 = this.f7286l;
            if (view8 != null) {
                ViewExtensionKt.setScale(view8, Math.max(0.7f, progress));
            } else {
                k.Z("animateView");
                throw null;
            }
        }
    }

    public final void b(boolean z2, a aVar, int i6, boolean z3, int i10, f fVar) {
        k.m(aVar, "clearAllContainer");
        k.m(fVar, "clearAllTopMarginRatio");
        if (z2) {
            c(i6, i10, aVar);
            return;
        }
        Guideline guideline = aVar.f8750h;
        if (!z3) {
            guideline.setGuidelinePercent(((Number) fVar.f17967h).floatValue());
            return;
        }
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        Object obj = fVar.f17966e;
        if (zIsTabletModel) {
            float fFloatValue = ((Number) obj).floatValue() * getWindowBounds().getHeight();
            float dimension = getResources().getDimension(R.dimen.clear_all_button_min_height);
            int height = getWindowBounds().getHeight() - i10;
            if (i10 == 0) {
                height = getWindowBounds().getHeight() - getWindowBounds().getInsets().bottom;
            }
            if (fFloatValue + dimension > ((float) height)) {
                c(i6, i10, aVar);
                return;
            }
        }
        guideline.setGuidelinePercent(((Number) obj).floatValue());
    }

    public final void c(int i6, int i10, a aVar) {
        int height = getWindowBounds().getHeight() - i10;
        if (i10 == 0) {
            height = getWindowBounds().getHeight() - getWindowBounds().getInsets().bottom;
        }
        int height2 = getWindowBounds().getHeight() - i6;
        float dimension = getResources().getDimension(R.dimen.clear_all_button_min_height);
        float f10 = ((height2 + height) - dimension) / 2;
        float f11 = height;
        if (f10 + dimension > f11) {
            f10 = f11 - dimension;
        }
        aVar.f8750h.setGuidelinePercent(f10 / getWindowBounds().getHeight());
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7281e;
    }
}
