package com.honeyspace.sdk.quickoption;

import android.graphics.PointF;
import android.view.View;
import com.honeyspace.sdk.source.entity.BaseItem;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface DragListener {

    public static final class DefaultImpls {
        public static void onChangeTargetScreen(DragListener dragListener, View view) {
            k.m(view, "view");
        }

        public static boolean startDrag(DragListener dragListener, BaseItem baseItem, View view, int i6, PointF pointF) {
            k.m(baseItem, "iconItem");
            k.m(view, "view");
            return false;
        }

        public static /* synthetic */ boolean startDrag$default(DragListener dragListener, BaseItem baseItem, View view, int i6, PointF pointF, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: startDrag");
            }
            if ((i10 & 8) != 0) {
                pointF = null;
            }
            return dragListener.startDrag(baseItem, view, i6, pointF);
        }
    }

    void onChangeTargetScreen(View view);

    boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF);
}
