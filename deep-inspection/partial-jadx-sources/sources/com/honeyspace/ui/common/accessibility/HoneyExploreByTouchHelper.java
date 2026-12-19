package com.honeyspace.ui.common.accessibility;

import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.util.ArrayMap;
import android.view.MotionEvent;
import android.view.View;
import androidx.customview.widget.b;
import com.honeyspace.common.log.LogTag;
import gi.k;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import uh.a;
import um.e;
import z0.g;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyExploreByTouchHelper extends b implements LogTag, View.OnHoverListener {
    private final AccessibilityMoveOperator operator;
    private final String tag;
    private final Point touchOffset;
    private ArrayMap<Integer, Rect> virtualViewRects;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper$getVisibleVirtualViews$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper$getVisibleVirtualViews$1", f = "HoneyExploreByTouchHelper.kt", i = {0}, l = {39}, m = "invokeSuspend", n = {"i"}, s = {"I$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ List<Integer> $virtualViewIds;
        int I$0;
        int I$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(List<Integer> list, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$virtualViewIds = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneyExploreByTouchHelper.this.new AnonymousClass1(this.$virtualViewIds, continuation);
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0040 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:16:0x0049  */
        /* JADX WARN: Code duplicated, block: B:18:0x0054  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:12:0x003e -> B:14:0x0041). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
            /*
                r5 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r5.label
                r2 = 1
                if (r1 == 0) goto L1b
                if (r1 != r2) goto L13
                int r1 = r5.I$1
                int r3 = r5.I$0
                uh.a.l0(r6)
                goto L41
            L13:
                java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
                java.lang.String r6 = "call to 'resume' before 'invoke' with coroutine"
                r5.<init>(r6)
                throw r5
            L1b:
                uh.a.l0(r6)
                com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper r6 = com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper.this
                com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator r6 = r6.getOperator()
                int r6 = r6.getCellSize()
                int r6 = r6 - r2
                if (r6 < 0) goto L57
                r1 = 0
                r3 = r1
                r1 = r6
            L2e:
                com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper r6 = com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper.this
                com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator r6 = r6.getOperator()
                r5.I$0 = r3
                r5.I$1 = r1
                r5.label = r2
                java.lang.Object r6 = r6.shouldMakeVirtualView(r3, r5)
                if (r6 != r0) goto L41
                return r0
            L41:
                java.lang.Boolean r6 = (java.lang.Boolean) r6
                boolean r6 = r6.booleanValue()
                if (r6 == 0) goto L52
                java.util.List<java.lang.Integer> r6 = r5.$virtualViewIds
                java.lang.Integer r4 = kotlin.coroutines.jvm.internal.Boxing.boxInt(r3)
                r6.add(r4)
            L52:
                if (r3 == r1) goto L57
                int r3 = r3 + 1
                goto L2e
            L57:
                mm.n r5 = mm.n.f17980a
                return r5
            */
            throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper$onPerformActionForVirtualView$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper$onPerformActionForVirtualView$1", f = "HoneyExploreByTouchHelper.kt", i = {}, l = {63}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02581 extends SuspendLambda implements e {
        final /* synthetic */ int $virtualViewId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02581(int i6, Continuation<? super C02581> continuation) {
            super(2, continuation);
            this.$virtualViewId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneyExploreByTouchHelper.this.new C02581(this.$virtualViewId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                AccessibilityMoveOperator operator = HoneyExploreByTouchHelper.this.getOperator();
                int i10 = this.$virtualViewId;
                this.label = 1;
                if (operator.moveItem(i10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02581) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyExploreByTouchHelper(AccessibilityMoveOperator accessibilityMoveOperator) {
        super(accessibilityMoveOperator.getHost());
        k.m(accessibilityMoveOperator, "operator");
        this.operator = accessibilityMoveOperator;
        this.tag = "HoneyExploreByTouchHelper";
        this.virtualViewRects = new ArrayMap<>();
        this.touchOffset = accessibilityMoveOperator.getTouchOffset();
    }

    public final AccessibilityMoveOperator getOperator() {
        return this.operator;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // androidx.customview.widget.b
    public int getVirtualViewAt(float f10, float f11) {
        for (Map.Entry<Integer, Rect> entry : this.virtualViewRects.entrySet()) {
            if (entry.getValue().contains(tm.a.m0(f10) + this.touchOffset.x, tm.a.m0(f11) + this.touchOffset.y)) {
                Integer key = entry.getKey();
                k.l(key, "it.key");
                return key.intValue();
            }
        }
        return Integer.MIN_VALUE;
    }

    @Override // androidx.customview.widget.b
    public void getVisibleVirtualViews(List<Integer> list) {
        CoroutineScope scope;
        if (list == null || (scope = this.operator.getScope()) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(scope, null, null, new AnonymousClass1(list, null), 3, null);
    }

    @Override // android.view.View.OnHoverListener
    public boolean onHover(View view, MotionEvent motionEvent) {
        if (motionEvent != null) {
            return dispatchHoverEvent(motionEvent);
        }
        return false;
    }

    @Override // androidx.customview.widget.b
    public boolean onPerformActionForVirtualView(int i6, int i10, Bundle bundle) {
        if (i10 != 16) {
            return true;
        }
        CoroutineScope scope = this.operator.getScope();
        if (scope != null) {
            BuildersKt__Builders_commonKt.launch$default(scope, null, null, new C02581(i6, null), 3, null);
        }
        this.operator.endMoveItem(CustomAction.EndReason.SELF);
        return true;
    }

    @Override // androidx.customview.widget.b
    public void onPopulateNodeForVirtualView(int i6, g gVar) {
        k.m(gVar, "node");
        gVar.k(this.operator.getContentDescription(i6));
        gVar.a(16);
        Rect cellRect = this.operator.getCellRect(i6);
        gVar.f(cellRect);
        gVar.f26202a.setBoundsInScreen(cellRect);
        this.virtualViewRects.put(Integer.valueOf(i6), cellRect);
    }
}
