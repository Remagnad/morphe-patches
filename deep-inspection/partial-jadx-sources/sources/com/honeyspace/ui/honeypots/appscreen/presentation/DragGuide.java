package com.honeyspace.ui.honeypots.appscreen.presentation;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.dynamicanimation.animation.p;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.c;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.iconview.IconView;
import gi.k;
import java.util.concurrent.CancellationException;
import k9.a;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import ra.h0;
import ra.i0;
import ra.j0;

/* JADX INFO: loaded from: classes2.dex */
public final class DragGuide extends FrameLayout implements LogTag, View.OnDragListener {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f6720j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6721e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public i0 f6722h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Job f6723i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DragGuide(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6721e = "DragGuide";
        setOnDragListener(this);
    }

    public final i0 getDragGuideDragListener() {
        return this.f6722h;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6721e;
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        int i6 = 0;
        int i10 = 1;
        if (!((numValueOf != null && numValueOf.intValue() == 1) || (numValueOf != null && numValueOf.intValue() == 2))) {
            if (numValueOf != null && numValueOf.intValue() == 3) {
                Object localState = dragEvent.getLocalState();
                DragInfo dragInfo = localState instanceof DragInfo ? (DragInfo) localState : null;
                if (dragInfo != null) {
                    LogTagBuildersKt.info(this, "ACTION_DROP");
                    if (dragInfo.getDragItems().get(0).getView() instanceof IconView) {
                        dragInfo.getDropCallback().invoke(DropTarget.AppsDragGuide.INSTANCE, dragInfo);
                        View view2 = dragInfo.getDragItems().get(0).getView();
                        k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                        IconView iconView = (IconView) view2;
                        int[] iArr = new int[2];
                        getLocationOnScreen(iArr);
                        float x2 = dragEvent.getX() + iArr[0];
                        float y2 = dragEvent.getY() + iArr[1];
                        int iconSize = iconView.getIconStyle().getIconSize();
                        ImageView imageView = new ImageView(getContext());
                        Drawable icon = iconView.getIcon();
                        imageView.setImageBitmap(icon != null ? a.v0(icon, 0, 0, 7) : null);
                        imageView.setX(x2);
                        imageView.setY(y2 - (iconSize / 2));
                        addView(imageView, new ViewGroup.LayoutParams(iconSize, iconSize));
                        ViewGroup.LayoutParams layoutParams = iconView.getLayoutParams();
                        k.l(layoutParams, "dragIconView.layoutParams");
                        imageView.measure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(layoutParams.height, Integer.MIN_VALUE));
                        i1.a aVar = new i1.a(9, this, dragInfo);
                        q qVar = new q(new p());
                        qVar.b(new h0(i6, this, imageView));
                        qVar.a(new c(imageView, aVar, i10));
                        r rVar = new r();
                        rVar.b(200.0f);
                        rVar.a(0.78f);
                        qVar.f1943s = rVar;
                        qVar.e(0.002f);
                        qVar.g(0.0f);
                        qVar.k(1.0f);
                    }
                }
            } else if (numValueOf != null && numValueOf.intValue() == 5) {
                Object localState2 = dragEvent.getLocalState();
                DragInfo dragInfo2 = localState2 instanceof DragInfo ? (DragInfo) localState2 : null;
                if (dragInfo2 != null) {
                    LogTagBuildersKt.info(this, "ACTION_DRAG_ENTERED");
                    if (this.f6723i == null) {
                        this.f6723i = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new j0(this, dragInfo2, null), 3, null);
                    }
                }
            } else {
                if (!((numValueOf != null && numValueOf.intValue() == 6) || (numValueOf != null && numValueOf.intValue() == 4))) {
                    return false;
                }
                Job job = this.f6723i;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                this.f6723i = null;
            }
        }
        return true;
    }

    public final void setDragGuideDragListener(i0 i0Var) {
        this.f6722h = i0Var;
    }
}
