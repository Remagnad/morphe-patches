package com.honeyspace.ui.common.iconview;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.transition.FolderView;
import com.honeyspace.ui.common.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderIconView extends IconView implements FolderView {
    public static final Companion Companion = new Companion(null);
    private static final int INVALID_POSITION = -1;
    private um.a createIconBitmap;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public FolderIconView(Context context) {
        this(context, null, 2, 0 == true ? 1 : 0);
        k.m(context, "context");
    }

    private final ArrayList<mm.k> createDropAnimInfoList(List<? extends View> list, int i6, int i10) {
        ArrayList<mm.k> arrayList = new ArrayList<>();
        int maxCountInPreview = FolderIconSupplier.Companion.getMaxCountInPreview();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(new mm.k((View) it.next(), Integer.valueOf(i6), FolderIconSupplier.Companion.getChildPosition$default(FolderIconSupplier.Companion, getIconStyle().getIconSize(), i6 == -1 ? maxCountInPreview / 2 : i6, getRtlMode(), false, 8, null)));
            i10++;
            i6 = i10 >= maxCountInPreview ? -1 : i6 + 1;
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getIconDropAnim$lambda$6$lambda$5(ArrayList arrayList, ValueAnimator valueAnimator, FolderIconView folderIconView, float f10, float f11, ValueAnimator valueAnimator2) {
        k.m(arrayList, "$infoList");
        k.m(folderIconView, "this$0");
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            mm.k kVar = (mm.k) it.next();
            int iIntValue = ((Number) kVar.f17977h).intValue();
            Object obj = kVar.f17976e;
            if (iIntValue == -1) {
                ((View) obj).setAlpha(1.0f - (valueAnimator.getAnimatedFraction() * 1.0f));
            }
            folderIconView.updateDropAnim((View) obj, valueAnimator.getAnimatedFraction(), f10, f11, (Point) kVar.f17978i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startDestroyAnim$lambda$2$lambda$1(int i6, int i10, ValueAnimator valueAnimator, Point point, FolderIconView folderIconView, ValueAnimator valueAnimator2) {
        k.m(point, "$position");
        k.m(folderIconView, "this$0");
        int iM0 = tm.a.m0((valueAnimator.getAnimatedFraction() * i10) + i6);
        int i11 = point.x;
        int iM1 = tm.a.m0(i11 - (valueAnimator.getAnimatedFraction() * i11));
        int i12 = point.y;
        int iM2 = tm.a.m0(i12 - (valueAnimator.getAnimatedFraction() * i12));
        Drawable icon = folderIconView.getIcon();
        if (icon != null) {
            icon.setBounds(iM1, iM2, iM1 + iM0, iM0 + iM2);
        }
        folderIconView.getFolderBackground().setScale(folderIconView.getFolderBackground().getScale() - (valueAnimator.getAnimatedFraction() * (folderIconView.getFolderBackground().getScale() - 1.0f)));
        folderIconView.invalidate();
    }

    public final void doOnIconDropEnd() {
        h iconSupplier = getIconSupplier();
        FolderIconSupplier folderIconSupplier = iconSupplier instanceof FolderIconSupplier ? (FolderIconSupplier) iconSupplier : null;
        if (folderIconSupplier != null) {
            folderIconSupplier.setDrawOnlyIcon(false);
        }
        getFolderBackground().setScale(1.0f);
    }

    public final um.a getCreateIconBitmap() {
        return this.createIconBitmap;
    }

    @Override // com.honeyspace.ui.common.iconview.IconView
    public ValueAnimator getIconDropAnim(List<? extends View> list) {
        k.m(list, "dropViews");
        final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        h iconSupplier = getIconSupplier();
        k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
        int drawIconCount = ((FolderIconSupplier) iconSupplier).getDrawIconCount();
        valueAnimatorOfFloat.setDuration(350L);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator(2.0f));
        final float x2 = list.get(0).getX();
        final float y2 = list.get(0).getY();
        final ArrayList<mm.k> arrayListCreateDropAnimInfoList = createDropAnimInfoList(list, drawIconCount >= FolderIconSupplier.Companion.getMaxCountInPreview() ? -1 : drawIconCount, drawIconCount);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.ui.common.iconview.b
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                FolderIconView.getIconDropAnim$lambda$6$lambda$5(arrayListCreateDropAnimInfoList, valueAnimatorOfFloat, this, x2, y2, valueAnimator);
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.FolderIconView$getIconDropAnim$1$2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                FolderIconView folderIconView = this.this$0;
                folderIconView.setTextColor(folderIconView.getIconStyle().getTextColor());
            }
        });
        return valueAnimatorOfFloat;
    }

    @Override // com.honeyspace.ui.common.iconview.IconView
    public String getLabelDescription() {
        return TextUtils.isEmpty(getLabel()) ? getResources().getString(R.string.folder) : com.honeyspace.ui.common.parser.a.k(getLabel(), ", ", getResources().getString(R.string.folder));
    }

    @Override // com.honeyspace.ui.common.iconview.IconView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.IconView, com.honeyspace.sdk.transition.AnimatableIconView
    public boolean isBadgeDecoratedIcon(Intent intent) {
        k.m(intent, "intent");
        return false;
    }

    public final void setCreateIconBitmap(um.a aVar) {
        k.m(aVar, "<set-?>");
        this.createIconBitmap = aVar;
    }

    @Override // com.honeyspace.ui.common.iconview.IconView
    public void setFolderBackground(Drawable drawable, boolean z2) {
        h iconSupplier = getIconSupplier();
        FolderIconSupplier folderIconSupplier = iconSupplier instanceof FolderIconSupplier ? (FolderIconSupplier) iconSupplier : null;
        if (folderIconSupplier != null) {
            if (z2) {
                Bitmap bitmap = (Bitmap) this.createIconBitmap.mo181invoke();
                if (bitmap != null) {
                    Resources resources = getContext().getResources();
                    k.l(resources, "context.resources");
                    folderIconSupplier.setIcon(new BitmapDrawable(resources, bitmap));
                }
                folderIconSupplier.setDrawOnlyIcon(true);
            }
            setFolderBackground(z2, z2 ? null : new FolderIconView$setFolderBackground$1$endCallback$1(folderIconSupplier, this));
        }
    }

    public final void startDestroyAnim(IconItem iconItem, final um.a aVar) {
        k.m(aVar, "endCallback");
        if (iconItem == null) {
            getRemoveAnimation(aVar).start();
            return;
        }
        final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(450L);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator(2.0f));
        getFolderBackground().setScale(1.01f);
        float iconSize = getIconStyle().getIconSize();
        FolderIconSupplier.Companion companion = FolderIconSupplier.Companion;
        final int iM0 = tm.a.m0(companion.getSizeRatio() * iconSize);
        int iconSize2 = getIconStyle().getIconSize();
        final Point childPosition$default = FolderIconSupplier.Companion.getChildPosition$default(companion, getIconStyle().getIconSize(), 0, getRtlMode(), false, 8, null);
        h iconSupplier = getIconSupplier();
        FolderIconSupplier folderIconSupplier = iconSupplier instanceof FolderIconSupplier ? (FolderIconSupplier) iconSupplier : null;
        if (folderIconSupplier != null) {
            folderIconSupplier.setIconWithBg(iconItem.getIcon().getValue());
        }
        IconState value = iconItem.getIconState().getValue();
        if (value != null) {
            setIconState(value);
        }
        final int i6 = iconSize2 - iM0;
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.ui.common.iconview.a
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                FolderIconView.startDestroyAnim$lambda$2$lambda$1(iM0, i6, valueAnimatorOfFloat, childPosition$default, this, valueAnimator);
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.iconview.FolderIconView$startDestroyAnim$1$3
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator, boolean z2) {
                k.m(animator, "animation");
                aVar.mo181invoke();
            }
        });
        valueAnimatorOfFloat.start();
    }

    public /* synthetic */ FolderIconView(Context context, AttributeSet attributeSet, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FolderIconView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.tag = "FolderIconView";
        this.createIconBitmap = FolderIconView$createIconBitmap$1.INSTANCE;
    }
}
