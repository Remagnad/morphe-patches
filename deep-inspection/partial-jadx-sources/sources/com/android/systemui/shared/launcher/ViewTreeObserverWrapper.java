package com.android.systemui.shared.launcher;

import android.graphics.Rect;
import android.graphics.Region;
import android.view.ViewTreeObserver;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class ViewTreeObserverWrapper {
    private static final HashMap<OnComputeInsetsListener, ViewTreeObserver> sListenerObserverMap = new HashMap<>();
    private static final HashMap<OnComputeInsetsListener, ViewTreeObserver.OnComputeInternalInsetsListener> sListenerInternalListenerMap = new HashMap<>();

    public static final class InsetsInfo {
        public static final int TOUCHABLE_INSETS_CONTENT = 1;
        public static final int TOUCHABLE_INSETS_FRAME = 0;
        public static final int TOUCHABLE_INSETS_REGION = 3;
        public static final int TOUCHABLE_INSETS_VISIBLE = 2;
        int mTouchableInsets;
        public final Rect contentInsets = new Rect();
        public final Rect visibleInsets = new Rect();
        public final Region touchableRegion = new Region();

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || InsetsInfo.class != obj.getClass()) {
                return false;
            }
            InsetsInfo insetsInfo = (InsetsInfo) obj;
            return this.mTouchableInsets == insetsInfo.mTouchableInsets && this.contentInsets.equals(insetsInfo.contentInsets) && this.visibleInsets.equals(insetsInfo.visibleInsets) && this.touchableRegion.equals(insetsInfo.touchableRegion);
        }

        public int hashCode() {
            return ((this.touchableRegion.hashCode() + ((this.visibleInsets.hashCode() + (this.contentInsets.hashCode() * 31)) * 31)) * 31) + this.mTouchableInsets;
        }

        public void setTouchableInsets(int i6) {
            this.mTouchableInsets = i6;
        }
    }

    public interface OnComputeInsetsListener {
        void onComputeInsets(InsetsInfo insetsInfo);
    }

    public static void addOnComputeInsetsListener(ViewTreeObserver viewTreeObserver, final OnComputeInsetsListener onComputeInsetsListener) {
        ViewTreeObserver.OnComputeInternalInsetsListener onComputeInternalInsetsListener = new ViewTreeObserver.OnComputeInternalInsetsListener() { // from class: com.android.systemui.shared.launcher.ViewTreeObserverWrapper.1
            public void onComputeInternalInsets(ViewTreeObserver.InternalInsetsInfo internalInsetsInfo) {
                InsetsInfo insetsInfo = new InsetsInfo();
                insetsInfo.contentInsets.set(internalInsetsInfo.contentInsets);
                insetsInfo.visibleInsets.set(internalInsetsInfo.visibleInsets);
                insetsInfo.touchableRegion.set(internalInsetsInfo.touchableRegion);
                onComputeInsetsListener.onComputeInsets(insetsInfo);
                internalInsetsInfo.contentInsets.set(insetsInfo.contentInsets);
                internalInsetsInfo.visibleInsets.set(insetsInfo.visibleInsets);
                internalInsetsInfo.touchableRegion.set(insetsInfo.touchableRegion);
                internalInsetsInfo.setTouchableInsets(insetsInfo.mTouchableInsets);
            }
        };
        sListenerObserverMap.put(onComputeInsetsListener, viewTreeObserver);
        sListenerInternalListenerMap.put(onComputeInsetsListener, onComputeInternalInsetsListener);
        viewTreeObserver.addOnComputeInternalInsetsListener(onComputeInternalInsetsListener);
    }

    public static void removeOnComputeInsetsListener(OnComputeInsetsListener onComputeInsetsListener) {
        HashMap<OnComputeInsetsListener, ViewTreeObserver> map = sListenerObserverMap;
        ViewTreeObserver viewTreeObserver = map.get(onComputeInsetsListener);
        HashMap<OnComputeInsetsListener, ViewTreeObserver.OnComputeInternalInsetsListener> map2 = sListenerInternalListenerMap;
        ViewTreeObserver.OnComputeInternalInsetsListener onComputeInternalInsetsListener = map2.get(onComputeInsetsListener);
        if (viewTreeObserver != null && onComputeInternalInsetsListener != null) {
            viewTreeObserver.removeOnComputeInternalInsetsListener(onComputeInternalInsetsListener);
        }
        map.remove(onComputeInsetsListener);
        map2.remove(onComputeInsetsListener);
    }
}
