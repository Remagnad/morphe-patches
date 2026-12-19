package com.android.systemui.surfaceeffects.ripple;

import gi.k;
import java.util.Iterator;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class MultiRippleController {
    public static final Companion Companion = new Companion(null);
    public static final int MAX_RIPPLE_NUMBER = 10;
    private final MultiRippleView multipleRippleView;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ void getMAX_RIPPLE_NUMBER$annotations() {
        }
    }

    public MultiRippleController(MultiRippleView multiRippleView) {
        k.m(multiRippleView, "multipleRippleView");
        this.multipleRippleView = multiRippleView;
    }

    public final void play(final RippleAnimation rippleAnimation) {
        k.m(rippleAnimation, "rippleAnimation");
        if (this.multipleRippleView.getRipples().size() >= 10) {
            return;
        }
        this.multipleRippleView.getRipples().add(rippleAnimation);
        rippleAnimation.play(new Runnable() { // from class: com.android.systemui.surfaceeffects.ripple.MultiRippleController.play.1
            @Override // java.lang.Runnable
            public final void run() {
                MultiRippleController.this.multipleRippleView.getRipples().remove(rippleAnimation);
            }
        });
        this.multipleRippleView.invalidate();
    }

    public final void updateColor(int i6) {
        Iterator<T> it = this.multipleRippleView.getRipples().iterator();
        while (it.hasNext()) {
            ((RippleAnimation) it.next()).updateColor(i6);
        }
    }
}
