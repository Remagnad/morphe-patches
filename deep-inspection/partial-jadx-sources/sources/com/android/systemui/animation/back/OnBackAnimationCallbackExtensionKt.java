package com.android.systemui.animation.back;

import android.util.DisplayMetrics;
import android.view.View;
import android.window.BackEvent;
import android.window.OnBackAnimationCallback;
import android.window.OnBackInvokedDispatcher;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class OnBackAnimationCallbackExtensionKt {

    /* JADX INFO: renamed from: com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt$onBackAnimationCallbackFrom$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final void invoke(BackEvent backEvent) {
            gi.k.m(backEvent, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((BackEvent) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt$onBackAnimationCallbackFrom$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements a {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m50invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m50invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt$onBackAnimationCallbackFrom$3, reason: invalid class name */
    public static final class AnonymousClass3 extends k implements a {
        public static final AnonymousClass3 INSTANCE = new AnonymousClass3();

        public AnonymousClass3() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m51invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m51invoke();
            return n.f17980a;
        }
    }

    public static final OnBackAnimationCallback onBackAnimationCallbackFrom(final BackAnimationSpec backAnimationSpec, final DisplayMetrics displayMetrics, final c cVar, final c cVar2, final a aVar, final a aVar2) {
        gi.k.m(backAnimationSpec, "backAnimationSpec");
        gi.k.m(displayMetrics, "displayMetrics");
        gi.k.m(cVar, "onBackProgressed");
        gi.k.m(cVar2, "onBackStarted");
        gi.k.m(aVar, "onBackInvoked");
        gi.k.m(aVar2, "onBackCancelled");
        return new OnBackAnimationCallback() { // from class: com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt.onBackAnimationCallbackFrom.4
            private float initialY;
            private final BackTransformation lastTransformation = new BackTransformation(0.0f, 0.0f, 0.0f, 7, null);

            @Override // android.window.OnBackAnimationCallback
            public void onBackCancelled() {
                aVar2.mo181invoke();
            }

            @Override // android.window.OnBackInvokedCallback
            public void onBackInvoked() {
                aVar.mo181invoke();
            }

            @Override // android.window.OnBackAnimationCallback
            public void onBackProgressed(BackEvent backEvent) {
                gi.k.m(backEvent, "backEvent");
                backAnimationSpec.getBackTransformation(backEvent, (backEvent.getTouchY() - this.initialY) / displayMetrics.heightPixels, this.lastTransformation);
                cVar.invoke(this.lastTransformation);
            }

            @Override // android.window.OnBackAnimationCallback
            public void onBackStarted(BackEvent backEvent) {
                gi.k.m(backEvent, "backEvent");
                this.initialY = backEvent.getTouchY();
                cVar2.invoke(backEvent);
            }
        };
    }

    public static /* synthetic */ OnBackAnimationCallback onBackAnimationCallbackFrom$default(BackAnimationSpec backAnimationSpec, DisplayMetrics displayMetrics, c cVar, c cVar2, a aVar, a aVar2, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            cVar2 = AnonymousClass1.INSTANCE;
        }
        c cVar3 = cVar2;
        if ((i6 & 16) != 0) {
            aVar = AnonymousClass2.INSTANCE;
        }
        a aVar3 = aVar;
        if ((i6 & 32) != 0) {
            aVar2 = AnonymousClass3.INSTANCE;
        }
        return onBackAnimationCallbackFrom(backAnimationSpec, displayMetrics, cVar, cVar3, aVar3, aVar2);
    }

    public static final void registerOnBackInvokedCallbackOnViewAttached(final View view, final OnBackInvokedDispatcher onBackInvokedDispatcher, final OnBackAnimationCallback onBackAnimationCallback, final int i6) {
        gi.k.m(view, "<this>");
        gi.k.m(onBackInvokedDispatcher, "onBackInvokedDispatcher");
        gi.k.m(onBackAnimationCallback, "onBackAnimationCallback");
        view.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.android.systemui.animation.back.OnBackAnimationCallbackExtensionKt.registerOnBackInvokedCallbackOnViewAttached.1
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view2) {
                gi.k.m(view2, "v");
                onBackInvokedDispatcher.registerOnBackInvokedCallback(i6, onBackAnimationCallback);
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view2) {
                gi.k.m(view2, "v");
                view.removeOnAttachStateChangeListener(this);
                onBackInvokedDispatcher.unregisterOnBackInvokedCallback(onBackAnimationCallback);
            }
        });
        if (view.isAttachedToWindow()) {
            onBackInvokedDispatcher.registerOnBackInvokedCallback(i6, onBackAnimationCallback);
        }
    }

    public static /* synthetic */ void registerOnBackInvokedCallbackOnViewAttached$default(View view, OnBackInvokedDispatcher onBackInvokedDispatcher, OnBackAnimationCallback onBackAnimationCallback, int i6, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        registerOnBackInvokedCallbackOnViewAttached(view, onBackInvokedDispatcher, onBackAnimationCallback, i6);
    }
}
