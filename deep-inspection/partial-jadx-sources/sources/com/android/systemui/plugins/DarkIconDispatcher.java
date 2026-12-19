package com.android.systemui.plugins;

import android.graphics.Rect;
import android.view.View;
import android.widget.ImageView;
import com.android.systemui.plugins.annotations.DependsOn;
import com.android.systemui.plugins.annotations.ProvidesInterface;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(version = 2)
@DependsOn(target = DarkReceiver.class)
public interface DarkIconDispatcher {
    public static final int DEFAULT_DARK_ICON_TINT = -1291845632;
    public static final int DEFAULT_ICON_TINT = -301989889;
    public static final int DEFAULT_WHITE_ICON_TINT = -301989889;
    public static final int VERSION = 2;
    public static final Rect sTmpRect = new Rect();
    public static final int[] sTmpInt2 = new int[2];

    @ProvidesInterface(version = 2)
    public interface DarkReceiver {
        public static final int VERSION = 2;

        void onDarkChanged(ArrayList<Rect> arrayList, float f10, int i6);
    }

    static int getTint(ArrayList<Rect> arrayList, View view, int i6) {
        if (isInAreas(arrayList, view)) {
            return i6;
        }
        return -301989889;
    }

    static boolean isInArea(Rect rect, View view) {
        if (rect.isEmpty()) {
            return true;
        }
        sTmpRect.set(rect);
        int[] iArr = sTmpInt2;
        view.getLocationOnScreen(iArr);
        int i6 = iArr[0];
        return (Math.max(0, Math.min(view.getWidth() + i6, rect.right) - Math.max(i6, rect.left)) * 2 > view.getWidth()) && (rect.top <= 0);
    }

    static boolean isInAreas(ArrayList<Rect> arrayList, View view) {
        if (arrayList.isEmpty()) {
            return true;
        }
        Iterator<Rect> it = arrayList.iterator();
        while (it.hasNext()) {
            if (isInArea(it.next(), view)) {
                return true;
            }
        }
        return false;
    }

    void addDarkReceiver(ImageView imageView);

    void addDarkReceiver(DarkReceiver darkReceiver);

    void applyDark(DarkReceiver darkReceiver);

    void removeDarkReceiver(ImageView imageView);

    void removeDarkReceiver(DarkReceiver darkReceiver);

    void setIconsDarkArea(ArrayList<Rect> arrayList);
}
