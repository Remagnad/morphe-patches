package com.honeyspace.gesture.recentsanimation;

import android.view.View;
import androidx.dynamicanimation.animation.o;
import androidx.dynamicanimation.animation.q;
import com.android.systemui.flags.FlagManager;
import com.android.systemui.shared.launcher.ViewRootImplCompat;
import gi.k;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class LeashControllerKtKt {

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.LeashControllerKtKt$springAnimation$1, reason: invalid class name */
    public static final class AnonymousClass1 extends o {
        final /* synthetic */ um.c $getter;
        final /* synthetic */ um.c $onUpdate;
        final /* synthetic */ e $setter;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str, um.c cVar, e eVar, um.c cVar2) {
            super(str);
            this.$getter = cVar;
            this.$setter = eVar;
            this.$onUpdate = cVar2;
        }

        @Override // androidx.dynamicanimation.animation.o
        public float getValue(T t10) {
            return ((Number) this.$getter.invoke(t10)).floatValue();
        }

        @Override // androidx.dynamicanimation.animation.o
        public void setValue(T t10, float f10) {
            this.$setter.invoke(t10, Float.valueOf(f10));
            this.$onUpdate.invoke(t10);
        }
    }

    public static final View getValidSurfaceControl(View view) {
        if (view == null || new ViewRootImplCompat(view).getRenderSurfaceControl() == null || !new ViewRootImplCompat(view).getRenderSurfaceControl().isValid()) {
            return null;
        }
        return view;
    }

    public static final <T> q springAnimation(String str, T t10, um.c cVar, e eVar, um.c cVar2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(cVar, "getter");
        k.m(eVar, "setter");
        k.m(cVar2, "onUpdate");
        k.Y();
        throw null;
    }
}
