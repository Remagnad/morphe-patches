package com.android.systemui.util;

import android.app.Dialog;
import android.util.DisplayMetrics;
import android.view.View;
import android.window.OnBackInvokedDispatcher;
import com.android.systemui.animation.back.BackAnimationSpec;
import com.android.systemui.animation.back.BackAnimationSpecForSysUiKt;
import com.android.systemui.animation.back.BackTransformation;
import com.android.systemui.animation.back.BackTransformationKt;
import com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class DialogKt {

    /* JADX INFO: renamed from: com.android.systemui.util.DialogKt$registerAnimationOnBackInvoked$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ View $targetView;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(View view) {
            super(1);
            this.$targetView = view;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((BackTransformation) obj);
            return n.f17980a;
        }

        public final void invoke(BackTransformation backTransformation) {
            gi.k.m(backTransformation, "backTransformation");
            BackTransformationKt.applyTo(backTransformation, this.$targetView);
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.util.DialogKt$registerAnimationOnBackInvoked$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements a {
        final /* synthetic */ Dialog $this_registerAnimationOnBackInvoked;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(Dialog dialog) {
            super(0);
            this.$this_registerAnimationOnBackInvoked = dialog;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m59invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m59invoke() {
            this.$this_registerAnimationOnBackInvoked.dismiss();
        }
    }

    public static final void registerAnimationOnBackInvoked(Dialog dialog, View view) {
        gi.k.m(dialog, "<this>");
        gi.k.m(view, "targetView");
        registerAnimationOnBackInvoked$default(dialog, view, null, 2, null);
    }

    public static /* synthetic */ void registerAnimationOnBackInvoked$default(Dialog dialog, View view, BackAnimationSpec backAnimationSpec, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            BackAnimationSpec.Companion companion = BackAnimationSpec.Companion;
            DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
            gi.k.l(displayMetrics, "targetView.resources.displayMetrics");
            backAnimationSpec = BackAnimationSpecForSysUiKt.floatingSystemSurfacesForSysUi(companion, displayMetrics);
        }
        registerAnimationOnBackInvoked(dialog, view, backAnimationSpec);
    }

    public static final void registerAnimationOnBackInvoked(Dialog dialog, View view, BackAnimationSpec backAnimationSpec) {
        gi.k.m(dialog, "<this>");
        gi.k.m(view, "targetView");
        gi.k.m(backAnimationSpec, "backAnimationSpec");
        OnBackInvokedDispatcher onBackInvokedDispatcher = dialog.getOnBackInvokedDispatcher();
        gi.k.l(onBackInvokedDispatcher, "onBackInvokedDispatcher");
        DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
        gi.k.l(displayMetrics, "targetView.resources.displayMetrics");
        OnBackAnimationCallbackExtensionKt.registerOnBackInvokedCallbackOnViewAttached$default(view, onBackInvokedDispatcher, OnBackAnimationCallbackExtensionKt.onBackAnimationCallbackFrom$default(backAnimationSpec, displayMetrics, new AnonymousClass1(view), null, new AnonymousClass2(dialog), null, 40, null), 0, 4, null);
    }
}
