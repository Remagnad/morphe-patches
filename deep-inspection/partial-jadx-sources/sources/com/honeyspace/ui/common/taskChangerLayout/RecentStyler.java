package com.honeyspace.ui.common.taskChangerLayout;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Insets;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.TypedValue;
import android.view.Display;
import androidx.fragment.app.y;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.f;
import mm.n;
import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class RecentStyler implements LogTag {
    private final DisplayStyleRepository displayStyleRepository;
    private final MutableStateFlow<RecentStyleData> gesture;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final LayoutStyle gridStyle;
    private final HoneySpaceUtility honeySpaceUtility;
    private final CoroutineDispatcher immediateDispatcher;
    private final LayoutStyle listStyle;
    private final MutableStateFlow<DisplayStyle> portDisplayStyle;
    private final MutableStateFlow<RecentStyleData> recent;
    private final LayoutStyle slimStyle;
    private final LayoutStyle stackStyle;
    private final String tag;
    private final TaskChangerRepository taskChangerRepository;
    private final LayoutStyle verticalStyle;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.RecentStyler$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.RecentStyler$1", f = "RecentStyler.kt", i = {}, l = {77}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentStyler.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<DisplayStyle> info = RecentStyler.this.displayStyleRepository.getInfo();
                final RecentStyler recentStyler = RecentStyler.this;
                FlowCollector<? super DisplayStyle> flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.taskChangerLayout.RecentStyler.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((DisplayStyle) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(DisplayStyle displayStyle, Continuation<? super n> continuation) {
                        Object objEmit;
                        LogTagBuildersKt.info(recentStyler, "collect displayStyle info, " + displayStyle);
                        return (recentStyler.isPort(displayStyle.getBounds()) && (objEmit = recentStyler.getPortDisplayStyle().emit(displayStyle, continuation)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objEmit : n.f17980a;
                    }
                };
                this.label = 1;
                if (info.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class RecentStyleData {
        private final int bottomTaskCount;
        private final int circularListGap;
        private final float curveEffectScale;
        private final float deviceRadius;
        private final float gridExtraGap;
        private final int iconGravity;
        private final int iconSize;
        private final int iconStarMargin;
        private final float listSceneRadius;
        private final PointF listSceneScale;
        private final RectF listSceneSize;
        private final f mwRadius;
        private final int pageSideMargin;
        private final int pageSpacing;
        private final RectF sceneCoordinate;
        private final PointF sceneFullyScale;
        private final float sceneRadius;
        private final PointF sceneScale;
        private final int sceneStartMargin;
        private final int sceneTopMargin;
        private final int taskLockIconSize;
        private final RectF taskViewCoordinate;
        private final int topTaskCount;
        private final WindowBounds windowBounds;

        public RecentStyleData() {
            this(null, 0, 0, 0, null, null, 0, null, null, 0.0f, 0.0f, 0.0f, null, 0.0f, 0, 0, 0, 0, 0, 0, 0, null, null, 0.0f, 16777215, null);
        }

        public final WindowBounds component1() {
            return this.windowBounds;
        }

        public final float component10() {
            return this.gridExtraGap;
        }

        public final float component11() {
            return this.sceneRadius;
        }

        public final float component12() {
            return this.deviceRadius;
        }

        public final f component13() {
            return this.mwRadius;
        }

        public final float component14() {
            return this.curveEffectScale;
        }

        public final int component15() {
            return this.pageSpacing;
        }

        public final int component16() {
            return this.pageSideMargin;
        }

        public final int component17() {
            return this.sceneStartMargin;
        }

        public final int component18() {
            return this.circularListGap;
        }

        public final int component19() {
            return this.topTaskCount;
        }

        public final int component2() {
            return this.iconSize;
        }

        public final int component20() {
            return this.bottomTaskCount;
        }

        public final int component21() {
            return this.taskLockIconSize;
        }

        public final PointF component22() {
            return this.listSceneScale;
        }

        public final RectF component23() {
            return this.listSceneSize;
        }

        public final float component24() {
            return this.listSceneRadius;
        }

        public final int component3() {
            return this.iconGravity;
        }

        public final int component4() {
            return this.iconStarMargin;
        }

        public final PointF component5() {
            return this.sceneScale;
        }

        public final RectF component6() {
            return this.sceneCoordinate;
        }

        public final int component7() {
            return this.sceneTopMargin;
        }

        public final RectF component8() {
            return this.taskViewCoordinate;
        }

        public final PointF component9() {
            return this.sceneFullyScale;
        }

        public final RecentStyleData copy(WindowBounds windowBounds, int i6, int i10, int i11, PointF pointF, RectF rectF, int i12, RectF rectF2, PointF pointF2, float f10, float f11, float f12, f fVar, float f13, int i13, int i14, int i15, int i16, int i17, int i18, int i19, PointF pointF3, RectF rectF3, float f14) {
            k.m(windowBounds, "windowBounds");
            k.m(pointF, "sceneScale");
            k.m(rectF, "sceneCoordinate");
            k.m(rectF2, "taskViewCoordinate");
            k.m(pointF2, "sceneFullyScale");
            k.m(fVar, "mwRadius");
            k.m(pointF3, "listSceneScale");
            k.m(rectF3, "listSceneSize");
            return new RecentStyleData(windowBounds, i6, i10, i11, pointF, rectF, i12, rectF2, pointF2, f10, f11, f12, fVar, f13, i13, i14, i15, i16, i17, i18, i19, pointF3, rectF3, f14);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof RecentStyleData)) {
                return false;
            }
            RecentStyleData recentStyleData = (RecentStyleData) obj;
            return k.d(this.windowBounds, recentStyleData.windowBounds) && this.iconSize == recentStyleData.iconSize && this.iconGravity == recentStyleData.iconGravity && this.iconStarMargin == recentStyleData.iconStarMargin && k.d(this.sceneScale, recentStyleData.sceneScale) && k.d(this.sceneCoordinate, recentStyleData.sceneCoordinate) && this.sceneTopMargin == recentStyleData.sceneTopMargin && k.d(this.taskViewCoordinate, recentStyleData.taskViewCoordinate) && k.d(this.sceneFullyScale, recentStyleData.sceneFullyScale) && Float.compare(this.gridExtraGap, recentStyleData.gridExtraGap) == 0 && Float.compare(this.sceneRadius, recentStyleData.sceneRadius) == 0 && Float.compare(this.deviceRadius, recentStyleData.deviceRadius) == 0 && k.d(this.mwRadius, recentStyleData.mwRadius) && Float.compare(this.curveEffectScale, recentStyleData.curveEffectScale) == 0 && this.pageSpacing == recentStyleData.pageSpacing && this.pageSideMargin == recentStyleData.pageSideMargin && this.sceneStartMargin == recentStyleData.sceneStartMargin && this.circularListGap == recentStyleData.circularListGap && this.topTaskCount == recentStyleData.topTaskCount && this.bottomTaskCount == recentStyleData.bottomTaskCount && this.taskLockIconSize == recentStyleData.taskLockIconSize && k.d(this.listSceneScale, recentStyleData.listSceneScale) && k.d(this.listSceneSize, recentStyleData.listSceneSize) && Float.compare(this.listSceneRadius, recentStyleData.listSceneRadius) == 0;
        }

        public final int getBottomTaskCount() {
            return this.bottomTaskCount;
        }

        public final int getCircularListGap() {
            return this.circularListGap;
        }

        public final float getCurveEffectScale() {
            return this.curveEffectScale;
        }

        public final float getDeviceRadius() {
            return this.deviceRadius;
        }

        public final float getGridExtraGap() {
            return this.gridExtraGap;
        }

        public final int getIconGravity() {
            return this.iconGravity;
        }

        public final int getIconSize() {
            return this.iconSize;
        }

        public final int getIconStarMargin() {
            return this.iconStarMargin;
        }

        public final float getListSceneRadius() {
            return this.listSceneRadius;
        }

        public final PointF getListSceneScale() {
            return this.listSceneScale;
        }

        public final RectF getListSceneSize() {
            return this.listSceneSize;
        }

        public final f getMwRadius() {
            return this.mwRadius;
        }

        public final int getPageSideMargin() {
            return this.pageSideMargin;
        }

        public final int getPageSpacing() {
            return this.pageSpacing;
        }

        public final RectF getSceneCoordinate() {
            return this.sceneCoordinate;
        }

        public final PointF getSceneFullyScale() {
            return this.sceneFullyScale;
        }

        public final float getSceneRadius() {
            return this.sceneRadius;
        }

        public final PointF getSceneScale() {
            return this.sceneScale;
        }

        public final int getSceneStartMargin() {
            return this.sceneStartMargin;
        }

        public final int getSceneTopMargin() {
            return this.sceneTopMargin;
        }

        public final int getTaskLockIconSize() {
            return this.taskLockIconSize;
        }

        public final RectF getTaskViewCoordinate() {
            return this.taskViewCoordinate;
        }

        public final int getTopTaskCount() {
            return this.topTaskCount;
        }

        public final WindowBounds getWindowBounds() {
            return this.windowBounds;
        }

        public int hashCode() {
            return Float.hashCode(this.listSceneRadius) + ((this.listSceneSize.hashCode() + ((this.listSceneScale.hashCode() + i4.e.e(this.taskLockIconSize, i4.e.e(this.bottomTaskCount, i4.e.e(this.topTaskCount, i4.e.e(this.circularListGap, i4.e.e(this.sceneStartMargin, i4.e.e(this.pageSideMargin, i4.e.e(this.pageSpacing, android.support.v4.media.e.g(this.curveEffectScale, (this.mwRadius.hashCode() + android.support.v4.media.e.g(this.deviceRadius, android.support.v4.media.e.g(this.sceneRadius, android.support.v4.media.e.g(this.gridExtraGap, (this.sceneFullyScale.hashCode() + ((this.taskViewCoordinate.hashCode() + i4.e.e(this.sceneTopMargin, (this.sceneCoordinate.hashCode() + ((this.sceneScale.hashCode() + i4.e.e(this.iconStarMargin, i4.e.e(this.iconGravity, i4.e.e(this.iconSize, this.windowBounds.hashCode() * 31, 31), 31), 31)) * 31)) * 31, 31)) * 31)) * 31, 31), 31), 31)) * 31, 31), 31), 31), 31), 31), 31), 31), 31)) * 31)) * 31);
        }

        public String toString() {
            WindowBounds windowBounds = this.windowBounds;
            int i6 = this.iconSize;
            int i10 = this.iconGravity;
            int i11 = this.iconStarMargin;
            PointF pointF = this.sceneScale;
            RectF rectF = this.sceneCoordinate;
            int i12 = this.sceneTopMargin;
            RectF rectF2 = this.taskViewCoordinate;
            PointF pointF2 = this.sceneFullyScale;
            float f10 = this.gridExtraGap;
            float f11 = this.sceneRadius;
            float f12 = this.deviceRadius;
            f fVar = this.mwRadius;
            float f13 = this.curveEffectScale;
            int i13 = this.pageSpacing;
            int i14 = this.pageSideMargin;
            int i15 = this.sceneStartMargin;
            int i16 = this.circularListGap;
            int i17 = this.topTaskCount;
            int i18 = this.bottomTaskCount;
            int i19 = this.taskLockIconSize;
            PointF pointF3 = this.listSceneScale;
            RectF rectF3 = this.listSceneSize;
            float f14 = this.listSceneRadius;
            StringBuilder sb2 = new StringBuilder("RecentStyleData(windowBounds=");
            sb2.append(windowBounds);
            sb2.append(", iconSize=");
            sb2.append(i6);
            sb2.append(", iconGravity=");
            i4.e.u(sb2, i10, ", iconStarMargin=", i11, ", sceneScale=");
            sb2.append(pointF);
            sb2.append(", sceneCoordinate=");
            sb2.append(rectF);
            sb2.append(", sceneTopMargin=");
            sb2.append(i12);
            sb2.append(", taskViewCoordinate=");
            sb2.append(rectF2);
            sb2.append(", sceneFullyScale=");
            sb2.append(pointF2);
            sb2.append(", gridExtraGap=");
            sb2.append(f10);
            sb2.append(", sceneRadius=");
            android.support.v4.media.e.z(sb2, f11, ", deviceRadius=", f12, ", mwRadius=");
            sb2.append(fVar);
            sb2.append(", curveEffectScale=");
            sb2.append(f13);
            sb2.append(", pageSpacing=");
            i4.e.u(sb2, i13, ", pageSideMargin=", i14, ", sceneStartMargin=");
            i4.e.u(sb2, i15, ", circularListGap=", i16, ", topTaskCount=");
            i4.e.u(sb2, i17, ", bottomTaskCount=", i18, ", taskLockIconSize=");
            sb2.append(i19);
            sb2.append(", listSceneScale=");
            sb2.append(pointF3);
            sb2.append(", listSceneSize=");
            sb2.append(rectF3);
            sb2.append(", listSceneRadius=");
            sb2.append(f14);
            sb2.append(")");
            return sb2.toString();
        }

        public RecentStyleData(WindowBounds windowBounds, int i6, int i10, int i11, PointF pointF, RectF rectF, int i12, RectF rectF2, PointF pointF2, float f10, float f11, float f12, f fVar, float f13, int i13, int i14, int i15, int i16, int i17, int i18, int i19, PointF pointF3, RectF rectF3, float f14) {
            k.m(windowBounds, "windowBounds");
            k.m(pointF, "sceneScale");
            k.m(rectF, "sceneCoordinate");
            k.m(rectF2, "taskViewCoordinate");
            k.m(pointF2, "sceneFullyScale");
            k.m(fVar, "mwRadius");
            k.m(pointF3, "listSceneScale");
            k.m(rectF3, "listSceneSize");
            this.windowBounds = windowBounds;
            this.iconSize = i6;
            this.iconGravity = i10;
            this.iconStarMargin = i11;
            this.sceneScale = pointF;
            this.sceneCoordinate = rectF;
            this.sceneTopMargin = i12;
            this.taskViewCoordinate = rectF2;
            this.sceneFullyScale = pointF2;
            this.gridExtraGap = f10;
            this.sceneRadius = f11;
            this.deviceRadius = f12;
            this.mwRadius = fVar;
            this.curveEffectScale = f13;
            this.pageSpacing = i13;
            this.pageSideMargin = i14;
            this.sceneStartMargin = i15;
            this.circularListGap = i16;
            this.topTaskCount = i17;
            this.bottomTaskCount = i18;
            this.taskLockIconSize = i19;
            this.listSceneScale = pointF3;
            this.listSceneSize = rectF3;
            this.listSceneRadius = f14;
        }

        public RecentStyleData(WindowBounds windowBounds, int i6, int i10, int i11, PointF pointF, RectF rectF, int i12, RectF rectF2, PointF pointF2, float f10, float f11, float f12, f fVar, float f13, int i13, int i14, int i15, int i16, int i17, int i18, int i19, PointF pointF3, RectF rectF3, float f14, int i20, kotlin.jvm.internal.f fVar2) {
            this((i20 & 1) != 0 ? new WindowBounds(null, null, 0, 0, null, null, null, null, null, null, null, null, null, 8191, null) : windowBounds, (i20 & 2) != 0 ? 0 : i6, (i20 & 4) != 0 ? 1 : i10, (i20 & 8) != 0 ? 0 : i11, (i20 & 16) != 0 ? new PointF(1.0f, 1.0f) : pointF, (i20 & 32) != 0 ? new RectF() : rectF, (i20 & 64) != 0 ? 0 : i12, (i20 & 128) != 0 ? new RectF() : rectF2, (i20 & 256) != 0 ? new PointF(1.0f, 1.0f) : pointF2, (i20 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 0.0f : f10, (i20 & 1024) != 0 ? 0.0f : f11, (i20 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? 0.0f : f12, (i20 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? new f(Float.valueOf(0.0f), Float.valueOf(0.0f)) : fVar, (i20 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? 1.0f : f13, (i20 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? 0 : i13, (i20 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? 0 : i14, (i20 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? 0 : i15, (i20 & AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND) != 0 ? 0 : i16, (i20 & 262144) != 0 ? 0 : i17, (i20 & AppTransitionParams.TransitionParams.FLAG_DY) != 0 ? 0 : i18, (i20 & AppTransitionParams.TransitionParams.FLAG_WIDTH) != 0 ? 0 : i19, (i20 & 2097152) != 0 ? new PointF(1.0f, 1.0f) : pointF3, (4194304 & i20) != 0 ? new RectF() : rectF3, (i20 & AppTransitionParams.TransitionParams.FLAG_GESTURE) != 0 ? 0.0f : f14);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.RecentStyler$collectRecentStyleChange$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.RecentStyler$collectRecentStyleChange$1", f = "RecentStyler.kt", i = {}, l = {92}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03061 extends SuspendLambda implements e {
        final /* synthetic */ c $callback;
        final /* synthetic */ MutableStateFlow<RecentStyleData> $dataFlow;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03061(MutableStateFlow<RecentStyleData> mutableStateFlow, c cVar, Continuation<? super C03061> continuation) {
            super(2, continuation);
            this.$dataFlow = mutableStateFlow;
            this.$callback = cVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C03061(this.$dataFlow, this.$callback, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableStateFlow<RecentStyleData> mutableStateFlow = this.$dataFlow;
                final c cVar = this.$callback;
                FlowCollector<? super RecentStyleData> flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.taskChangerLayout.RecentStyler.collectRecentStyleChange.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((RecentStyleData) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(RecentStyleData recentStyleData, Continuation<? super n> continuation) {
                        cVar.invoke(recentStyleData);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (mutableStateFlow.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03061) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.RecentStyler$setRecentStyleData$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.RecentStyler$setRecentStyleData$1", f = "RecentStyler.kt", i = {}, l = {104}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03071 extends SuspendLambda implements e {
        final /* synthetic */ Context $context;
        final /* synthetic */ MutableStateFlow<RecentStyleData> $dataFlow;
        int label;
        final /* synthetic */ RecentStyler this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03071(MutableStateFlow<RecentStyleData> mutableStateFlow, RecentStyler recentStyler, Context context, Continuation<? super C03071> continuation) {
            super(2, continuation);
            this.$dataFlow = mutableStateFlow;
            this.this$0 = recentStyler;
            this.$context = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C03071(this.$dataFlow, this.this$0, this.$context, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableStateFlow<RecentStyleData> mutableStateFlow = this.$dataFlow;
                RecentStyleData recentStyleData = this.this$0.getRecentStyleData(this.$context);
                this.label = 1;
                if (mutableStateFlow.emit(recentStyleData, this) == coroutine_suspended) {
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
            return ((C03071) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Inject
    public RecentStyler(LayoutStyle layoutStyle, LayoutStyle layoutStyle2, LayoutStyle layoutStyle3, LayoutStyle layoutStyle4, LayoutStyle layoutStyle5, HoneySpaceUtility honeySpaceUtility, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher, TaskChangerRepository taskChangerRepository, DisplayStyleRepository displayStyleRepository, CoroutineScope coroutineScope) {
        k.m(layoutStyle, "listStyle");
        k.m(layoutStyle2, "gridStyle");
        k.m(layoutStyle3, "stackStyle");
        k.m(layoutStyle4, "verticalStyle");
        k.m(layoutStyle5, "slimStyle");
        k.m(honeySpaceUtility, "honeySpaceUtility");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(coroutineDispatcher, "immediateDispatcher");
        k.m(taskChangerRepository, "taskChangerRepository");
        k.m(displayStyleRepository, "displayStyleRepository");
        k.m(coroutineScope, "applicationScope");
        this.listStyle = layoutStyle;
        this.gridStyle = layoutStyle2;
        this.stackStyle = layoutStyle3;
        this.verticalStyle = layoutStyle4;
        this.slimStyle = layoutStyle5;
        this.honeySpaceUtility = honeySpaceUtility;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.immediateDispatcher = coroutineDispatcher;
        this.taskChangerRepository = taskChangerRepository;
        this.displayStyleRepository = displayStyleRepository;
        this.tag = "RecentStyler";
        this.recent = StateFlowKt.MutableStateFlow(new RecentStyleData(null, 0, 0, 0, null, null, 0, null, null, 0.0f, 0.0f, 0.0f, null, 0.0f, 0, 0, 0, 0, 0, 0, 0, null, null, 0.0f, 16777215, null));
        this.gesture = StateFlowKt.MutableStateFlow(new RecentStyleData(null, 0, 0, 0, null, null, 0, null, null, 0.0f, 0.0f, 0.0f, null, 0.0f, 0, 0, 0, 0, 0, 0, 0, null, null, 0.0f, 16777215, null));
        this.portDisplayStyle = StateFlowKt.MutableStateFlow(new DisplayStyle(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0));
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    private final int getBottomTaskCount(Resources resources, LayoutStyle layoutStyle, int i6) {
        return (int) getValue(resources, layoutStyle.getBottomTaskCount().resInfo(i6));
    }

    private final int getCircularListGap(Resources resources, LayoutStyle layoutStyle, int i6, WindowBounds windowBounds) {
        return (int) (getValue(resources, layoutStyle.getCircularListGap().resInfo(i6)) * windowBounds.getWidth());
    }

    private final float getCurveEffectScale(Resources resources, LayoutStyle layoutStyle, int i6) {
        return getValue(resources, layoutStyle.getCurveEffect().resInfo(i6));
    }

    private final float getDeviceRadius(Context context) {
        return QuickStepContract.getWindowCornerRadius(context);
    }

    private final int getDisplayType(Context context) {
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return 0;
        }
        if (companion.isFoldModel() && TaskSceneExtensionKt.isUnFolded(context)) {
            return 1;
        }
        return (!companion.isFoldModel() || TaskSceneExtensionKt.isUnFolded(context)) ? 3 : 2;
    }

    private final float getGridExtraLowGap(Resources resources, LayoutStyle layoutStyle, int i6) {
        return getValue(resources, layoutStyle.getGridExtraLowGap().resInfo(i6));
    }

    private final int getIconGravity(LayoutStyle layoutStyle, boolean z2) {
        return layoutStyle.getIconGravity(z2);
    }

    private final int getIconSize(Context context, LayoutStyle layoutStyle, int i6, WindowBounds windowBounds, boolean z2, boolean z3, boolean z9) {
        int iconSize = com.honeyspace.ui.common.suggestedapps.LayoutStyle.Companion.getLayoutInfo(context, windowBounds, z2, z3).getIconStyleInfo().getIconSize();
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        float fFloatValue = ((Number) TaskSceneExtensionKt.getFirst(z9, Float.valueOf(getValue(resources, layoutStyle.getSideIconRatio().resInfo(i6))), Float.valueOf(1.0f))).floatValue();
        Resources resources2 = context.getResources();
        k.l(resources2, "context.resources");
        return (int) (iconSize * getValue(resources2, layoutStyle.getIconRatio().resInfo(i6)) * fFloatValue);
    }

    private final int getIconStartMargin(Context context, LayoutStyle layoutStyle, int i6, RectF rectF) {
        Resources resources = context.getResources();
        k.l(resources, "context.resources");
        return (int) (rectF.width() * getValue(resources, layoutStyle.getIconStartMargin().resInfo(i6)));
    }

    private final f getMWRadius(Resources resources) {
        return new f(Float.valueOf(resources.getDimension(R.dimen.task_scene_stage_mw_out_corner_radius)), Float.valueOf(resources.getDimension(R.dimen.task_scene_stage_mw_divider_corner_radius)));
    }

    private final float getMiniModeSceneScale(Resources resources, LayoutStyle layoutStyle, int i6, boolean z2) {
        return ((Number) TaskSceneExtensionKt.getFirst(z2, Float.valueOf(getValue(resources, layoutStyle.getMiniModeScale().resInfo(i6))), Float.valueOf(1.0f))).floatValue();
    }

    private final int getPageSideMargin(Resources resources, LayoutStyle layoutStyle, int i6, WindowBounds windowBounds) {
        return (int) (getValue(resources, layoutStyle.getPageSideMargin().resInfo(i6)) * windowBounds.getWidth());
    }

    private final int getPageSpacing(Resources resources, LayoutStyle layoutStyle, int i6, WindowBounds windowBounds, RectF rectF, float f10) {
        return layoutStyle.getPageSpacing(getValue(resources, layoutStyle.getUxPageSpacing().resInfo(i6)), f10, windowBounds.getWidth(), rectF.width());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RecentStyleData getRecentStyleData(Context context) {
        LayoutStyle layoutStyle;
        Resources resources = context.getResources();
        int displayType = getDisplayType(context);
        int iIntValue = this.taskChangerRepository.getTaskChangerLayout().getValue().intValue();
        if (iIntValue == 1) {
            layoutStyle = this.gridStyle;
        } else if (iIntValue == 2) {
            layoutStyle = this.stackStyle;
        } else if (iIntValue != 3) {
            layoutStyle = iIntValue != 4 ? this.listStyle : this.slimStyle;
        } else {
            layoutStyle = this.verticalStyle;
        }
        LayoutStyle layoutStyle2 = layoutStyle;
        boolean zBooleanValue = this.taskChangerRepository.getMiniModeEnabled().getValue().booleanValue();
        boolean z2 = this.taskChangerRepository.getAppLabelEnabled().getValue().booleanValue() || isVerticalStyle() || isSlimStyle();
        boolean zBooleanValue2 = this.taskChangerRepository.getSearchButtonEnabled().getValue().booleanValue();
        boolean zBooleanValue3 = this.taskChangerRepository.getSuggestedAppsEnabled().getValue().booleanValue();
        WindowBounds windowBounds = getWindowBounds(context);
        boolean z3 = displayType == 3;
        DisplayStyle value = this.portDisplayStyle.getValue();
        if (z3 && !value.getBounds().isEmpty()) {
            Insets insetsIgnoreCutout = value.getInsetsIgnoreCutout();
            Display display = context.getDisplay();
            int rotation = display != null ? display.getRotation() : 0;
            if (rotation == 1) {
                insetsIgnoreCutout = Insets.of(insetsIgnoreCutout.top, insetsIgnoreCutout.right, insetsIgnoreCutout.bottom, insetsIgnoreCutout.left);
            } else if (rotation == 3) {
                insetsIgnoreCutout = Insets.of(insetsIgnoreCutout.bottom, insetsIgnoreCutout.left, insetsIgnoreCutout.top, insetsIgnoreCutout.right);
            }
            k.l(insetsIgnoreCutout, "portDisplayStyle.insetsI…      }\n                }");
            windowBounds.setInsetsIgnoreCutout(insetsIgnoreCutout);
        }
        k.l(resources, "res");
        PointF sceneScale = getSceneScale(resources, layoutStyle2, displayType, getMiniModeSceneScale(resources, layoutStyle2, displayType, zBooleanValue));
        int sceneStartMargin = getSceneStartMargin(windowBounds, resources, layoutStyle2, displayType);
        RectF sceneSize = getSceneSize(windowBounds, sceneScale);
        RectF sceneCoordinate = getSceneCoordinate(resources, layoutStyle2, displayType, windowBounds, getSceneLeft(windowBounds, sceneSize, sceneStartMargin), sceneSize, zBooleanValue, zBooleanValue3, zBooleanValue2);
        int iconSize = getIconSize(context, layoutStyle2, displayType, windowBounds, isNewDex(), isEasyMode(), z2);
        int iconGravity = getIconGravity(layoutStyle2, z2);
        int iconStartMargin = getIconStartMargin(context, layoutStyle2, displayType, sceneCoordinate);
        int sceneTopMargin = getSceneTopMargin(layoutStyle2, iconSize, z2);
        RectF taskViewCoordinate = getTaskViewCoordinate(sceneCoordinate, sceneStartMargin, sceneTopMargin);
        PointF sceneFullyScale = getSceneFullyScale(windowBounds, sceneScale);
        float gridExtraLowGap = getGridExtraLowGap(resources, layoutStyle2, displayType);
        float sceneRadius = getSceneRadius(resources, layoutStyle2);
        float deviceRadius = getDeviceRadius(context);
        f mWRadius = getMWRadius(resources);
        float curveEffectScale = getCurveEffectScale(resources, layoutStyle2, displayType);
        int pageSpacing = getPageSpacing(resources, layoutStyle2, displayType, windowBounds, sceneCoordinate, curveEffectScale);
        int pageSideMargin = getPageSideMargin(resources, layoutStyle2, displayType, windowBounds);
        int circularListGap = getCircularListGap(resources, layoutStyle2, displayType, windowBounds);
        int topTaskCount = getTopTaskCount(resources, layoutStyle2, displayType);
        int bottomTaskCount = getBottomTaskCount(resources, layoutStyle2, displayType);
        int taskLockIconSize = getTaskLockIconSize(context, sceneCoordinate);
        PointF sceneScale2 = getSceneScale(resources, this.listStyle, displayType, 1.0f);
        RecentStyleData recentStyleData = new RecentStyleData(windowBounds, iconSize, iconGravity, iconStartMargin, sceneScale, sceneCoordinate, sceneTopMargin, taskViewCoordinate, sceneFullyScale, gridExtraLowGap, sceneRadius, deviceRadius, mWRadius, curveEffectScale, pageSpacing, pageSideMargin, sceneStartMargin, circularListGap, topTaskCount, bottomTaskCount, taskLockIconSize, sceneScale2, getSceneSize(windowBounds, sceneScale2), getSceneRadius(resources, this.listStyle));
        LogTagBuildersKt.info(this, "context = " + context + ", styleData = " + recentStyleData);
        return recentStyleData;
    }

    private final RectF getSceneCoordinate(Resources resources, LayoutStyle layoutStyle, int i6, WindowBounds windowBounds, float f10, RectF rectF, boolean z2, boolean z3, boolean z9) {
        RectF rectF2 = new RectF(windowBounds.getBounds());
        float fHeight = rectF2.height() * getSceneTop(resources, layoutStyle, i6, z2, z3, z9);
        return new RectF(f10, fHeight, rectF.width() + f10, rectF.height() + fHeight);
    }

    private final PointF getSceneFullyScale(WindowBounds windowBounds, PointF pointF) {
        RectF rectF = new RectF(windowBounds.getBounds());
        RectF rectFInset = TaskSceneExtensionKt.inset(rectF, TaskSceneExtensionKt.toRectF(windowBounds.getInsetsIgnoreCutout()));
        if (!rectFInset.isEmpty()) {
            if (!(pointF.x == 0.0f)) {
                if (!(pointF.y == 0.0f)) {
                    return new PointF((rectF.width() / rectFInset.width()) / pointF.x, (rectF.height() / rectFInset.height()) / pointF.y);
                }
            }
        }
        return new PointF(1.0f, 1.0f);
    }

    private final float getSceneLeft(WindowBounds windowBounds, RectF rectF, int i6) {
        return ((new RectF(windowBounds.getBounds()).width() - rectF.width()) + i6) / 2.0f;
    }

    private final float getSceneRadius(Resources resources, LayoutStyle layoutStyle) {
        return layoutStyle.getSceneRadius(resources);
    }

    private final PointF getSceneScale(Resources resources, LayoutStyle layoutStyle, int i6, float f10) {
        return new PointF(getValue(resources, layoutStyle.getSceneScaleX().resInfo(i6)), getValue(resources, layoutStyle.getSceneScaleY().resInfo(i6)) * f10);
    }

    private final RectF getSceneSize(WindowBounds windowBounds, PointF pointF) {
        RectF rectFInset = TaskSceneExtensionKt.inset(new RectF(windowBounds.getBounds()), windowBounds.getInsetsIgnoreCutout());
        return new RectF(0.0f, 0.0f, rectFInset.width() * pointF.x, rectFInset.height() * pointF.y);
    }

    private final int getSceneStartMargin(WindowBounds windowBounds, Resources resources, LayoutStyle layoutStyle, int i6) {
        return (int) (getValue(resources, layoutStyle.getSceneStart().resInfo(i6)) * windowBounds.getWidth());
    }

    private final float getSceneTop(Resources resources, LayoutStyle layoutStyle, int i6, boolean z2, boolean z3, boolean z9) {
        float value = getValue(resources, layoutStyle.getSceneTop().resInfo(i6));
        float value2 = getValue(resources, layoutStyle.getMiniModeTopMarginRatio().resInfo(i6));
        float value3 = getValue(resources, layoutStyle.getSuggestedAppsGap().resInfo(i6));
        float value4 = getValue(resources, layoutStyle.getSearchButtonGap().resInfo(i6));
        Float fValueOf = Float.valueOf(value2);
        Float fValueOf2 = Float.valueOf(0.0f);
        return (((Number) TaskSceneExtensionKt.getFirst(z3, fValueOf2, Float.valueOf(value3))).floatValue() + (((Number) TaskSceneExtensionKt.getFirst(z2, fValueOf, fValueOf2)).floatValue() + value)) - ((Number) TaskSceneExtensionKt.getFirst(z9, fValueOf2, Float.valueOf(value4))).floatValue();
    }

    private final int getSceneTopMargin(LayoutStyle layoutStyle, int i6, boolean z2) {
        return layoutStyle.getSceneTopMargin(i6, z2);
    }

    private final int getTaskLockIconSize(Context context, RectF rectF) {
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(R.dimen.small_task_lock_button_size);
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(R.dimen.task_lock_button_size);
        return Float.min(rectF.width(), rectF.height()) < ((float) (dimensionPixelSize2 * 2)) ? dimensionPixelSize : dimensionPixelSize2;
    }

    private final RectF getTaskViewCoordinate(RectF rectF, int i6, int i10) {
        if (isVerticalStyle() || isSlimStyle()) {
            RectF rectF2 = new RectF(rectF);
            rectF2.left -= i6;
            return rectF2;
        }
        RectF rectF3 = new RectF(rectF);
        rectF3.top -= i10;
        return rectF3;
    }

    private final int getTopTaskCount(Resources resources, LayoutStyle layoutStyle, int i6) {
        return (int) getValue(resources, layoutStyle.getTopTaskCount().resInfo(i6));
    }

    private final float getValue(Resources resources, int i6) {
        TypedValue typedValue = new TypedValue();
        resources.getValue(i6, typedValue, true);
        return typedValue.getFloat();
    }

    private final WindowBounds getWindowBounds(Context context) {
        return this.honeySpaceUtility.getWindowBound(context);
    }

    private final boolean isEasyMode() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getEASY_MODE_SWITCH()).getValue();
        return num != null && num.intValue() == 0;
    }

    private final boolean isNewDex() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        return num != null && num.intValue() == 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isPort(Rect rect) {
        return rect.width() < rect.height();
    }

    private final boolean isSlimStyle() {
        return this.taskChangerRepository.getTaskChangerLayout().getValue().intValue() == 4;
    }

    private final boolean isVerticalStyle() {
        return this.taskChangerRepository.getTaskChangerLayout().getValue().intValue() == 3;
    }

    public final void collectRecentStyleChange(MutableStateFlow<RecentStyleData> mutableStateFlow, CoroutineScope coroutineScope, c cVar) {
        k.m(mutableStateFlow, "dataFlow");
        k.m(coroutineScope, "scope");
        k.m(cVar, "callback");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, this.immediateDispatcher, null, new C03061(mutableStateFlow, cVar, null), 2, null);
    }

    public final MutableStateFlow<RecentStyleData> getGesture() {
        return this.gesture;
    }

    public final MutableStateFlow<DisplayStyle> getPortDisplayStyle() {
        return this.portDisplayStyle;
    }

    public final MutableStateFlow<RecentStyleData> getRecent() {
        return this.recent;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setRecentStyleData(MutableStateFlow<RecentStyleData> mutableStateFlow, CoroutineScope coroutineScope, Context context) {
        k.m(mutableStateFlow, "dataFlow");
        k.m(coroutineScope, "scope");
        k.m(context, "context");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, this.immediateDispatcher, null, new C03071(mutableStateFlow, this, context, null), 2, null);
    }
}
