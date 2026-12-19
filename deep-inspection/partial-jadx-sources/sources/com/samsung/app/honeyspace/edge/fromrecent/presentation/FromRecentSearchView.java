package com.samsung.app.honeyspace.edge.fromrecent.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.KeyEvent;
import androidx.appcompat.widget.SearchView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FromRecentSearchView extends SearchView implements LogTag {

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final String f8017s0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FromRecentSearchView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        k.m(attributeSet, "attrs");
        this.f8017s0 = "FromRecent.FromRecentSearchView";
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0010  */
    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        boolean z2;
        if (keyEvent != null) {
            try {
                if (keyEvent.getKeyCode() == 66) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } catch (RuntimeException e3) {
                LogTagBuildersKt.errorInfo$default((LogTag) this, (Throwable) e3, false, 2, (Object) null);
                return true;
            }
        } else {
            z2 = false;
        }
        if (z2) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f8017s0;
    }

    @Override // androidx.appcompat.widget.SearchView, androidx.appcompat.widget.q1, android.view.View
    public final void onMeasure(int i6, int i10) {
        try {
            super.onMeasure(i6, i10);
        } catch (RuntimeException e3) {
            LogTagBuildersKt.errorInfo$default((LogTag) this, (Throwable) e3, false, 2, (Object) null);
            setMeasuredDimension(i6, i10);
        }
    }
}
