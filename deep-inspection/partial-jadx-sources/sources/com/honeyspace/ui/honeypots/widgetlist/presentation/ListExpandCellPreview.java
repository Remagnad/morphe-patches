package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.common.widget.RoundDrawableWrapper;
import com.honeyspace.ui.common.widget.RoundedCornerEnforcement;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ff.d;
import gf.j;
import gi.k;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.internal.LockFreeTaskQueueCore;
import tm.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ListExpandCellPreview extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7393e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j f7394h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ImageView f7395i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f7396j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f7397k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f7398l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f7399m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7400n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Point f7401o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListExpandCellPreview(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7393e = "ListExpandCellPreview";
        this.f7397k = 1;
        this.f7398l = 1;
        this.f7399m = 1.0f;
        this.f7401o = new Point();
    }

    public final void a(ef.k kVar, BaseData baseData, boolean z2) {
        RoundDrawableWrapper roundDrawableWrapper;
        d dVar;
        Point point;
        this.f7397k = a.u(baseData.getSpan().charAt(0));
        this.f7398l = a.u(baseData.getSpan().charAt(2));
        this.f7396j = z2;
        WidgetListViewModel widgetListViewModel = kVar.f9790n;
        if (widgetListViewModel != null && (dVar = widgetListViewModel.F) != null && (point = (Point) dVar.f11225k.getValue()) != null) {
            this.f7401o = point;
        }
        ImageView imageView = kVar.f9785i;
        if (z2) {
            Resources resources = getContext().getResources();
            int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.widget_cell_shortcut_size);
            int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.ged_home_cell_width);
            int dimensionPixelSize3 = resources.getDimensionPixelSize(R.dimen.ged_home_cell_height);
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(dimensionPixelSize2, dimensionPixelSize3, Bitmap.Config.ARGB_8888);
            int i6 = (dimensionPixelSize2 - dimensionPixelSize) / 2;
            int i10 = (dimensionPixelSize3 - dimensionPixelSize) / 2;
            Drawable drawable = baseData.getDrawable();
            if (drawable != null) {
                drawable.setBounds(i6, i10, dimensionPixelSize + i6, dimensionPixelSize + i10);
                drawable.draw(new Canvas(bitmapCreateBitmap));
            }
            k.l(bitmapCreateBitmap, "result");
            imageView.setImageBitmap(bitmapCreateBitmap);
        } else {
            Drawable drawable2 = baseData.getDrawable();
            UserHandle userHandle = baseData.getUserHandle();
            if (drawable2 != null) {
                RoundedCornerEnforcement.Companion companion = RoundedCornerEnforcement.Companion;
                Context context = getContext();
                k.l(context, "context");
                float fComputeEnforcedRadius = companion.computeEnforcedRadius(context);
                float[] fArr = new float[8];
                fArr[0] = fComputeEnforcedRadius;
                fArr[1] = fComputeEnforcedRadius;
                fArr[2] = fComputeEnforcedRadius;
                fArr[3] = fComputeEnforcedRadius;
                fArr[4] = userHandle.semGetIdentifier() == 0 ? fComputeEnforcedRadius : 0.0f;
                fArr[5] = userHandle.semGetIdentifier() == 0 ? fComputeEnforcedRadius : 0.0f;
                fArr[6] = fComputeEnforcedRadius;
                fArr[7] = fComputeEnforcedRadius;
                roundDrawableWrapper = new RoundDrawableWrapper(drawable2, fArr);
            } else {
                roundDrawableWrapper = null;
            }
            imageView.setImageDrawable(roundDrawableWrapper);
            WidgetExpandViewModel widgetExpandViewModelC = kVar.c();
            if (widgetExpandViewModelC != null) {
                b(imageView, widgetExpandViewModelC);
            }
        }
        this.f7395i = imageView;
    }

    public final void b(View view, WidgetExpandViewModel widgetExpandViewModel) {
        Flow flowOnEach;
        int i6 = this.f7397k;
        int i10 = this.f7398l;
        Point point = this.f7401o;
        k.m(point, SharedDataConstants.WORKSPACE_SIZE_KEY);
        Flow flow = FlowKt.flow(new hf.a(widgetExpandViewModel, i6, i10, point, null));
        if (flow == null || (flowOnEach = FlowKt.onEach(flow, new gf.k(this, view, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, ViewExtensionKt.getViewScope(this));
    }

    public final j getHostView() {
        return this.f7394h;
    }

    public final ImageView getImage() {
        return this.f7395i;
    }

    public final int getSpanX() {
        return this.f7397k;
    }

    public final int getSpanY() {
        return this.f7398l;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7393e;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        Number numberValueOf;
        View childAt;
        ViewGroup.LayoutParams layoutParams;
        int i11;
        View childAt2;
        View childAt3;
        boolean z2;
        float measuredWidth;
        float measuredHeight;
        super.onMeasure(i6, i10);
        int size = View.MeasureSpec.getSize(i6);
        View view = this.f7394h;
        if (view == null) {
            view = this.f7395i;
        }
        if (view != null) {
            boolean z3 = true;
            float f10 = 1.0f;
            if (view instanceof AppWidgetHostView) {
                int measuredWidth2 = getMeasuredWidth();
                int measuredHeight2 = getMeasuredHeight();
                j jVar = this.f7394h;
                if (jVar != null && (childAt2 = jVar.getChildAt(0)) != null) {
                    if (childAt2.getLayoutParams().width == -1 || childAt2.getLayoutParams().height == -1) {
                        j jVar2 = this.f7394h;
                        if (jVar2 != null && (childAt3 = jVar2.getChildAt(0)) != null && getMeasuredHeight() >= 0 && getMeasuredWidth() >= 0) {
                            int measuredWidth3 = childAt3.getMeasuredWidth();
                            int measuredHeight3 = childAt3.getMeasuredHeight();
                            if (measuredWidth3 > getMeasuredWidth()) {
                                measuredWidth = getMeasuredWidth() / measuredWidth3;
                                z2 = true;
                            } else {
                                z2 = false;
                                measuredWidth = 1.0f;
                            }
                            if (measuredHeight3 > getMeasuredHeight()) {
                                measuredHeight = getMeasuredHeight() / measuredHeight3;
                            } else {
                                z3 = z2;
                                measuredHeight = 1.0f;
                            }
                            if (z3) {
                                float fMin = Math.min(measuredWidth, measuredHeight);
                                this.f7399m = fMin;
                                j jVar3 = this.f7394h;
                                if (jVar3 != null) {
                                    jVar3.setScaleX(fMin);
                                }
                                j jVar4 = this.f7394h;
                                if (jVar4 != null) {
                                    jVar4.setScaleY(this.f7399m);
                                }
                            } else {
                                j jVar5 = this.f7394h;
                                if (jVar5 != null) {
                                    jVar5.setScaleX(1.0f);
                                }
                                j jVar6 = this.f7394h;
                                if (jVar6 != null) {
                                    jVar6.setScaleY(1.0f);
                                }
                            }
                        }
                    } else {
                        j jVar7 = this.f7394h;
                        if (jVar7 != null && jVar7.getChildCount() == 1) {
                            j jVar8 = this.f7394h;
                            if (jVar8 != null) {
                                jVar8.measure(View.MeasureSpec.makeMeasureSpec(LockFreeTaskQueueCore.MAX_CAPACITY_MASK, 0), View.MeasureSpec.makeMeasureSpec(LockFreeTaskQueueCore.MAX_CAPACITY_MASK, 0));
                            }
                            j jVar9 = this.f7394h;
                            View childAt4 = jVar9 != null ? jVar9.getChildAt(0) : null;
                            if (childAt4 != null) {
                                int measuredWidth4 = childAt4.getMeasuredWidth();
                                int measuredHeight4 = childAt4.getMeasuredHeight();
                                if (measuredWidth4 != 0 && measuredHeight4 != 0) {
                                    ViewGroup.LayoutParams layoutParams2 = childAt4.getLayoutParams();
                                    if (layoutParams2 != null && layoutParams2.width == -2) {
                                        layoutParams2.width = measuredWidth4;
                                    }
                                    if (layoutParams2 != null && layoutParams2.height == -2) {
                                        layoutParams2.height = measuredHeight4;
                                    }
                                    childAt4.setLayoutParams(layoutParams2);
                                    ViewParent parent = getParent();
                                    k.k(parent, "null cannot be cast to non-null type android.widget.LinearLayout");
                                    Object parent2 = ((LinearLayout) parent).getParent();
                                    k.k(parent2, "null cannot be cast to non-null type android.view.View");
                                    float fMin2 = Math.min((measuredWidth2 - (((View) parent2).getPaddingLeft() * 2)) / measuredWidth4, measuredHeight2 / measuredHeight4);
                                    this.f7399m = fMin2;
                                    if (fMin2 <= 1.0f) {
                                        f10 = fMin2;
                                    }
                                }
                            }
                        }
                        j jVar10 = this.f7394h;
                        if (jVar10 != null) {
                            jVar10.setScaleX(f10);
                        }
                        j jVar11 = this.f7394h;
                        if (jVar11 != null) {
                            jVar11.setScaleY(f10);
                        }
                    }
                }
            } else {
                ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
                if (this.f7396j) {
                    layoutParams3.width = -2;
                    layoutParams3.height = -2;
                } else {
                    int i12 = layoutParams3.width;
                    int i13 = layoutParams3.height;
                    float f11 = i12;
                    float f12 = size / f11;
                    if (f12 > 1.0f) {
                        f12 = 1.0f;
                    }
                    this.f7399m = f12;
                    layoutParams3.width = (int) (f11 * f12);
                    layoutParams3.height = (int) (i13 * f12);
                    int measuredWidth5 = getMeasuredWidth();
                    int measuredHeight5 = getMeasuredHeight();
                    ImageView imageView = this.f7395i;
                    if (imageView != null) {
                        ViewParent parent3 = getParent();
                        Object parent4 = parent3 != null ? parent3.getParent() : null;
                        View view2 = parent4 instanceof View ? (View) parent4 : null;
                        int paddingLeft = measuredWidth5 - (view2 != null ? view2.getPaddingLeft() : 0);
                        ViewParent parent5 = getParent();
                        Object parent6 = parent5 != null ? parent5.getParent() : null;
                        View view3 = parent6 instanceof View ? (View) parent6 : null;
                        float paddingRight = paddingLeft - (view3 != null ? view3.getPaddingRight() : 0);
                        if (measuredHeight5 >= 0 && paddingRight >= 0.0f) {
                            float intrinsicWidth = paddingRight / imageView.getDrawable().getIntrinsicWidth();
                            if (intrinsicWidth > 1.0f) {
                                intrinsicWidth = 1.0f;
                            }
                            this.f7399m = intrinsicWidth;
                            ViewGroup.LayoutParams layoutParams4 = imageView.getLayoutParams();
                            if (layoutParams4 != null) {
                                if (this.f7398l > 1) {
                                    float intrinsicHeight = this.f7400n / imageView.getDrawable().getIntrinsicHeight();
                                    this.f7399m = Math.min(this.f7399m, intrinsicHeight <= 1.0f ? intrinsicHeight : 1.0f);
                                }
                                layoutParams4.width = (int) (imageView.getDrawable().getIntrinsicWidth() * this.f7399m);
                                layoutParams4.height = (int) (imageView.getDrawable().getIntrinsicHeight() * this.f7399m);
                                imageView.setLayoutParams(layoutParams4);
                            }
                        }
                    }
                }
            }
        }
        j jVar12 = this.f7394h;
        if (jVar12 != null && (childAt = jVar12.getChildAt(0)) != null && (layoutParams = childAt.getLayoutParams()) != null && (i11 = layoutParams.height) != -1) {
            j jVar13 = this.f7394h;
            ViewGroup.LayoutParams layoutParams5 = jVar13 != null ? jVar13.getLayoutParams() : null;
            if (layoutParams5 != null) {
                layoutParams5.height = i11;
            }
        }
        j jVar14 = this.f7394h;
        if (jVar14 != null) {
            View childAt5 = jVar14.getChildAt(0);
            numberValueOf = Float.valueOf((childAt5 != null ? childAt5.getMeasuredHeight() : 0) * this.f7399m);
        } else {
            ImageView imageView2 = this.f7395i;
            numberValueOf = Integer.valueOf(imageView2 != null ? imageView2.getMeasuredHeight() : 0);
        }
        int iIntValue = numberValueOf.intValue();
        if (iIntValue > 0) {
            setMeasuredDimension(i6, iIntValue);
        }
    }

    public final void setHostView(j jVar) {
        this.f7394h = jVar;
    }

    public final void setImage(ImageView imageView) {
        this.f7395i = imageView;
    }

    public final void setShortcut(boolean z2) {
        this.f7396j = z2;
    }

    public final void setSpanX(int i6) {
        this.f7397k = i6;
    }

    public final void setSpanY(int i6) {
        this.f7398l = i6;
    }
}
