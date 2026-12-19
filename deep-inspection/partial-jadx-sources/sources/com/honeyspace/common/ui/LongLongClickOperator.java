package com.honeyspace.common.ui;

import android.graphics.Point;
import android.view.DragEvent;
import android.view.ViewConfiguration;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public class LongLongClickOperator {
    public static final Companion Companion = new Companion(null);
    private static final int LONG_LONG_CLICK_THRESHOLD = 30;
    private static final float LONG_LONG_CLICK_TIME_RATIO = 1.75f;
    private boolean isLongLongClickEnable;
    private a longLongClickListener;
    private final CoroutineScope scope;
    private final Point touchStartPoint;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.ui.LongLongClickOperator$checkLongLongClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.ui.LongLongClickOperator$checkLongLongClick$1", f = "LongLongClickOperator.kt", i = {}, l = {32}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LongLongClickOperator.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                long longPressTimeout = (long) (ViewConfiguration.getLongPressTimeout() * LongLongClickOperator.LONG_LONG_CLICK_TIME_RATIO);
                this.label = 1;
                if (DelayKt.delay(longPressTimeout, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            if (LongLongClickOperator.this.isLongLongClickEnable()) {
                a longLongClickListener = LongLongClickOperator.this.getLongLongClickListener();
                if (longLongClickListener != null) {
                    longLongClickListener.mo181invoke();
                }
                LongLongClickOperator.this.setLongLongClickEnable(false);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public LongLongClickOperator(CoroutineScope coroutineScope) {
        k.m(coroutineScope, "scope");
        this.scope = coroutineScope;
        this.touchStartPoint = new Point(0, 0);
    }

    public final void checkLongLongClick(DragEvent dragEvent) {
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z2 = true;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            this.touchStartPoint.x = (int) dragEvent.getX();
            this.touchStartPoint.y = (int) dragEvent.getY();
            BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getDefault(), null, new AnonymousClass1(null), 2, null);
        } else {
            if (numValueOf != null && numValueOf.intValue() == 2) {
                if (Math.hypot(this.touchStartPoint.x - dragEvent.getX(), this.touchStartPoint.y - dragEvent.getY()) > 30.0d) {
                    this.isLongLongClickEnable = false;
                    return;
                }
                return;
            }
            if (!((numValueOf != null && numValueOf.intValue() == 4) || (numValueOf != null && numValueOf.intValue() == 6)) && (numValueOf == null || numValueOf.intValue() != 3)) {
                z2 = false;
            }
            if (z2) {
                this.isLongLongClickEnable = false;
            }
        }
    }

    public final a getLongLongClickListener() {
        return this.longLongClickListener;
    }

    public final boolean isLongLongClickEnable() {
        return this.isLongLongClickEnable;
    }

    public final void setLongLongClickEnable(boolean z2) {
        this.isLongLongClickEnable = z2;
    }

    public final void setLongLongClickListener(a aVar) {
        this.longLongClickListener = aVar;
    }
}
