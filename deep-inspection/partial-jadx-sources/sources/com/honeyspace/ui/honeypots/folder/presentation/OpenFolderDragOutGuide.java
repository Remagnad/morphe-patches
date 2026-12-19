package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.View;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import bb.c;
import bb.e;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.drag.DragInfo;
import eb.x1;
import gi.k;
import hb.i0;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFolderDragOutGuide extends TextView implements View.OnDragListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6795e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Job f6796h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public i0 f6797i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f6798j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderDragOutGuide(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6795e = "OpenFolderDragOutGuide";
        setOnDragListener(this);
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6795e;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x006b  */
    /* JADX WARN: Code duplicated, block: B:44:0x007b  */
    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        DragInfo dragInfo;
        boolean z2;
        boolean z3;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 5) {
            i0 i0Var = this.f6797i;
            if (i0Var != null) {
                Object parent = getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                View view2 = (View) parent;
                if (view2.getScaleX() < 0.99f || view2.getScaleY() < 0.99f) {
                    z2 = true;
                } else {
                    if (view2.getTranslationX() == 0.0f) {
                        if (view2.getTranslationY() == 0.0f) {
                            if (view2.getAlpha() == 1.0f) {
                                z2 = false;
                            } else {
                                z2 = true;
                            }
                        } else {
                            z2 = true;
                        }
                    } else {
                        z2 = true;
                    }
                }
                if (z2) {
                    i0 i0Var2 = this.f6797i;
                    z3 = i0Var2 != null && i0Var2.f13082o0;
                }
                i0Var.p1(z3);
            }
            i0 i0Var3 = this.f6797i;
            LogTagBuildersKt.info(this, "ACTION_DRAG_ENTERED " + (i0Var3 != null ? Boolean.valueOf(i0Var3.Q()) : null));
        } else if (numValueOf != null && numValueOf.intValue() == 2) {
            i0 i0Var4 = this.f6797i;
            if (i0Var4 != null && i0Var4.Q() && (dragInfo = i0Var4.X) != null && this.f6796h == null) {
                this.f6796h = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new x1(this, dragInfo, null), 3, null);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 6) {
            Job job = this.f6796h;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.f6796h = null;
        } else if (numValueOf != null && numValueOf.intValue() == 3) {
            LogTagBuildersKt.info(this, "ACTION_DROP");
            Job job2 = this.f6796h;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            this.f6796h = null;
            i0 i0Var5 = this.f6797i;
            if (i0Var5 != null) {
                if (i0Var5.X == null) {
                    i0Var5.i(dragEvent);
                } else {
                    i0Var5.W0(dragEvent, this, true);
                }
            }
        }
        return true;
    }

    public final void setUp(boolean z2) {
        i0 i0Var = null;
        if (z2) {
            c cVar = (c) DataBindingUtil.getBinding(this);
            if (cVar != null) {
                i0Var = cVar.f3683h;
            }
        } else {
            e eVar = (e) DataBindingUtil.getBinding(this);
            if (eVar != null) {
                i0Var = eVar.f3686h;
            }
        }
        this.f6797i = i0Var;
        if (z2) {
        }
        this.f6798j = z2;
    }
}
