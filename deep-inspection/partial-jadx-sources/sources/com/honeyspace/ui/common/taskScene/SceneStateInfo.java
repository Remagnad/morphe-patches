package com.honeyspace.ui.common.taskScene;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.support.v4.media.e;
import cn.n;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SceneStateInfo {
    public static final Companion Companion = new Companion(null);
    public static final int MAX_TASK_SIZE = 3;
    private final List<RectF> destFullBgCropBounds;
    private final List<RectF> destFullCropBounds;
    private final List<RectF> destShrinkBgCropBounds;
    private final List<RectF> destShrinkCropBounds;
    private final RectF destStageCropBounds;
    private final List<float[]> fullCornerRadii;
    private final float fullProgress;
    private final List<RectF> launchClipInsets;
    private final List<RectF> launchDestBounds;
    private final List<RectF> launchSrcBounds;
    private final a shrinkCornerRadius;
    private final float shrinkProgress;
    private final List<RectF> srcFullCropBounds;
    private final List<RectF> srcShrinkCropBounds;
    private final float stageCornerRadius;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskScene.SceneStateInfo$10, reason: invalid class name */
    public static final class AnonymousClass10 extends k implements a {
        public static final AnonymousClass10 INSTANCE = new AnonymousClass10();

        public AnonymousClass10() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Float mo181invoke() {
            return Float.valueOf(0.0f);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public SceneStateInfo() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, 0.0f, 0.0f, 0.0f, 32767, null);
    }

    private final float currentProgress(float f10) {
        float f11 = this.shrinkProgress;
        if ((Float.isInfinite(f11) || Float.isNaN(f11)) ? false : true) {
            float f12 = this.fullProgress;
            if ((Float.isInfinite(f12) || Float.isNaN(f12)) ? false : true) {
                if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
                    if (!(f10 == 0.0f)) {
                        float f13 = this.fullProgress;
                        float f14 = this.shrinkProgress;
                        if (!(f13 == f14)) {
                            return c.n(((f10 - f14) * f13) / ((f13 - f14) * f10), 0.0f, 1.0f);
                        }
                    }
                }
            }
        }
        return 0.0f;
    }

    private final List<RectF> getSrcCropBounds(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), this.srcShrinkCropBounds, this.srcFullCropBounds);
    }

    public final List<RectF> component1() {
        return this.launchSrcBounds;
    }

    public final RectF component10() {
        return this.destStageCropBounds;
    }

    public final a component11() {
        return this.shrinkCornerRadius;
    }

    public final List<float[]> component12() {
        return this.fullCornerRadii;
    }

    public final float component13() {
        return this.stageCornerRadius;
    }

    public final float component14() {
        return this.shrinkProgress;
    }

    public final float component15() {
        return this.fullProgress;
    }

    public final List<RectF> component2() {
        return this.launchDestBounds;
    }

    public final List<RectF> component3() {
        return this.launchClipInsets;
    }

    public final List<RectF> component4() {
        return this.srcShrinkCropBounds;
    }

    public final List<RectF> component5() {
        return this.srcFullCropBounds;
    }

    public final List<RectF> component6() {
        return this.destShrinkCropBounds;
    }

    public final List<RectF> component7() {
        return this.destFullCropBounds;
    }

    public final List<RectF> component8() {
        return this.destShrinkBgCropBounds;
    }

    public final List<RectF> component9() {
        return this.destFullBgCropBounds;
    }

    public final SceneStateInfo copy(List<? extends RectF> list, List<? extends RectF> list2, List<? extends RectF> list3, List<? extends RectF> list4, List<? extends RectF> list5, List<? extends RectF> list6, List<? extends RectF> list7, List<? extends RectF> list8, List<? extends RectF> list9, RectF rectF, a aVar, List<float[]> list10, float f10, float f11, float f12) {
        gi.k.m(list, "launchSrcBounds");
        gi.k.m(list2, "launchDestBounds");
        gi.k.m(list3, "launchClipInsets");
        gi.k.m(list4, "srcShrinkCropBounds");
        gi.k.m(list5, "srcFullCropBounds");
        gi.k.m(list6, "destShrinkCropBounds");
        gi.k.m(list7, "destFullCropBounds");
        gi.k.m(list8, "destShrinkBgCropBounds");
        gi.k.m(list9, "destFullBgCropBounds");
        gi.k.m(rectF, "destStageCropBounds");
        gi.k.m(aVar, "shrinkCornerRadius");
        gi.k.m(list10, "fullCornerRadii");
        return new SceneStateInfo(list, list2, list3, list4, list5, list6, list7, list8, list9, rectF, aVar, list10, f10, f11, f12);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SceneStateInfo)) {
            return false;
        }
        SceneStateInfo sceneStateInfo = (SceneStateInfo) obj;
        return gi.k.d(this.launchSrcBounds, sceneStateInfo.launchSrcBounds) && gi.k.d(this.launchDestBounds, sceneStateInfo.launchDestBounds) && gi.k.d(this.launchClipInsets, sceneStateInfo.launchClipInsets) && gi.k.d(this.srcShrinkCropBounds, sceneStateInfo.srcShrinkCropBounds) && gi.k.d(this.srcFullCropBounds, sceneStateInfo.srcFullCropBounds) && gi.k.d(this.destShrinkCropBounds, sceneStateInfo.destShrinkCropBounds) && gi.k.d(this.destFullCropBounds, sceneStateInfo.destFullCropBounds) && gi.k.d(this.destShrinkBgCropBounds, sceneStateInfo.destShrinkBgCropBounds) && gi.k.d(this.destFullBgCropBounds, sceneStateInfo.destFullBgCropBounds) && gi.k.d(this.destStageCropBounds, sceneStateInfo.destStageCropBounds) && gi.k.d(this.shrinkCornerRadius, sceneStateInfo.shrinkCornerRadius) && gi.k.d(this.fullCornerRadii, sceneStateInfo.fullCornerRadii) && Float.compare(this.stageCornerRadius, sceneStateInfo.stageCornerRadius) == 0 && Float.compare(this.shrinkProgress, sceneStateInfo.shrinkProgress) == 0 && Float.compare(this.fullProgress, sceneStateInfo.fullProgress) == 0;
    }

    public final int getAlpha(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), 0, ScoverState.TYPE_NFC_SMART_COVER);
    }

    public final int getColor(float f10, int i6, int i10) {
        return r0.a.d(currentProgress(f10), i6, i10);
    }

    public final List<float[]> getCornerRadii(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), ((Number) this.shrinkCornerRadius.mo181invoke()).floatValue(), this.fullCornerRadii);
    }

    public final float getCornerRadius(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), ((Number) this.shrinkCornerRadius.mo181invoke()).floatValue(), this.stageCornerRadius);
    }

    public final List<RectF> getDestBgCropBounds(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), this.destShrinkBgCropBounds, this.destFullBgCropBounds);
    }

    public final List<RectF> getDestCropBounds(float f10) {
        return RangeMapperUtils.INSTANCE.mapRange(currentProgress(f10), this.destShrinkCropBounds, this.destFullCropBounds);
    }

    public final List<RectF> getDestFullBgCropBounds() {
        return this.destFullBgCropBounds;
    }

    public final List<RectF> getDestFullCropBounds() {
        return this.destFullCropBounds;
    }

    public final List<RectF> getDestShrinkBgCropBounds() {
        return this.destShrinkBgCropBounds;
    }

    public final List<RectF> getDestShrinkCropBounds() {
        return this.destShrinkCropBounds;
    }

    public final RectF getDestStageCropBounds() {
        return this.destStageCropBounds;
    }

    public final List<float[]> getFullCornerRadii() {
        return this.fullCornerRadii;
    }

    public final float getFullProgress() {
        return this.fullProgress;
    }

    public final List<RectF> getLaunchClipInsets() {
        return this.launchClipInsets;
    }

    public final List<RectF> getLaunchDestBounds() {
        return this.launchDestBounds;
    }

    public final List<RectF> getLaunchSrcBounds() {
        return this.launchSrcBounds;
    }

    public final List<Matrix> getPositionMatrix(float f10) {
        List<RectF> destCropBounds = getDestCropBounds(f10);
        List<RectF> srcCropBounds = getSrcCropBounds(f10);
        ArrayList arrayList = new ArrayList(n.u0(srcCropBounds, 10));
        int i6 = 0;
        for (Object obj : srcCropBounds) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Matrix matrix = new Matrix();
            matrix.setRectToRect((RectF) obj, destCropBounds.get(i6), Matrix.ScaleToFit.FILL);
            arrayList.add(matrix);
            i6 = i10;
        }
        return arrayList;
    }

    public final a getShrinkCornerRadius() {
        return this.shrinkCornerRadius;
    }

    public final float getShrinkProgress() {
        return this.shrinkProgress;
    }

    public final List<RectF> getSrcFullCropBounds() {
        return this.srcFullCropBounds;
    }

    public final List<RectF> getSrcShrinkCropBounds() {
        return this.srcShrinkCropBounds;
    }

    public final float getStageCornerRadius() {
        return this.stageCornerRadius;
    }

    public int hashCode() {
        return Float.hashCode(this.fullProgress) + e.g(this.shrinkProgress, e.g(this.stageCornerRadius, com.honeyspace.ui.common.parser.a.d(this.fullCornerRadii, (this.shrinkCornerRadius.hashCode() + ((this.destStageCropBounds.hashCode() + com.honeyspace.ui.common.parser.a.d(this.destFullBgCropBounds, com.honeyspace.ui.common.parser.a.d(this.destShrinkBgCropBounds, com.honeyspace.ui.common.parser.a.d(this.destFullCropBounds, com.honeyspace.ui.common.parser.a.d(this.destShrinkCropBounds, com.honeyspace.ui.common.parser.a.d(this.srcFullCropBounds, com.honeyspace.ui.common.parser.a.d(this.srcShrinkCropBounds, com.honeyspace.ui.common.parser.a.d(this.launchClipInsets, com.honeyspace.ui.common.parser.a.d(this.launchDestBounds, this.launchSrcBounds.hashCode() * 31, 31), 31), 31), 31), 31), 31), 31), 31)) * 31)) * 31, 31), 31), 31);
    }

    public String toString() {
        List<RectF> list = this.launchSrcBounds;
        List<RectF> list2 = this.launchDestBounds;
        List<RectF> list3 = this.launchClipInsets;
        List<RectF> list4 = this.srcShrinkCropBounds;
        List<RectF> list5 = this.srcFullCropBounds;
        List<RectF> list6 = this.destShrinkCropBounds;
        List<RectF> list7 = this.destFullCropBounds;
        List<RectF> list8 = this.destShrinkBgCropBounds;
        List<RectF> list9 = this.destFullBgCropBounds;
        RectF rectF = this.destStageCropBounds;
        a aVar = this.shrinkCornerRadius;
        List<float[]> list10 = this.fullCornerRadii;
        float f10 = this.stageCornerRadius;
        float f11 = this.shrinkProgress;
        float f12 = this.fullProgress;
        StringBuilder sb2 = new StringBuilder("SceneStateInfo(launchSrcBounds=");
        sb2.append(list);
        sb2.append(", launchDestBounds=");
        sb2.append(list2);
        sb2.append(", launchClipInsets=");
        sb2.append(list3);
        sb2.append(", srcShrinkCropBounds=");
        sb2.append(list4);
        sb2.append(", srcFullCropBounds=");
        sb2.append(list5);
        sb2.append(", destShrinkCropBounds=");
        sb2.append(list6);
        sb2.append(", destFullCropBounds=");
        sb2.append(list7);
        sb2.append(", destShrinkBgCropBounds=");
        sb2.append(list8);
        sb2.append(", destFullBgCropBounds=");
        sb2.append(list9);
        sb2.append(", destStageCropBounds=");
        sb2.append(rectF);
        sb2.append(", shrinkCornerRadius=");
        sb2.append(aVar);
        sb2.append(", fullCornerRadii=");
        sb2.append(list10);
        sb2.append(", stageCornerRadius=");
        e.z(sb2, f10, ", shrinkProgress=", f11, ", fullProgress=");
        sb2.append(f12);
        sb2.append(")");
        return sb2.toString();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SceneStateInfo(List<? extends RectF> list, List<? extends RectF> list2, List<? extends RectF> list3, List<? extends RectF> list4, List<? extends RectF> list5, List<? extends RectF> list6, List<? extends RectF> list7, List<? extends RectF> list8, List<? extends RectF> list9, RectF rectF, a aVar, List<float[]> list10, float f10, float f11, float f12) {
        gi.k.m(list, "launchSrcBounds");
        gi.k.m(list2, "launchDestBounds");
        gi.k.m(list3, "launchClipInsets");
        gi.k.m(list4, "srcShrinkCropBounds");
        gi.k.m(list5, "srcFullCropBounds");
        gi.k.m(list6, "destShrinkCropBounds");
        gi.k.m(list7, "destFullCropBounds");
        gi.k.m(list8, "destShrinkBgCropBounds");
        gi.k.m(list9, "destFullBgCropBounds");
        gi.k.m(rectF, "destStageCropBounds");
        gi.k.m(aVar, "shrinkCornerRadius");
        gi.k.m(list10, "fullCornerRadii");
        this.launchSrcBounds = list;
        this.launchDestBounds = list2;
        this.launchClipInsets = list3;
        this.srcShrinkCropBounds = list4;
        this.srcFullCropBounds = list5;
        this.destShrinkCropBounds = list6;
        this.destFullCropBounds = list7;
        this.destShrinkBgCropBounds = list8;
        this.destFullBgCropBounds = list9;
        this.destStageCropBounds = rectF;
        this.shrinkCornerRadius = aVar;
        this.fullCornerRadii = list10;
        this.stageCornerRadius = f10;
        this.shrinkProgress = f11;
        this.fullProgress = f12;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r18v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r19v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r20v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r21v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r22v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r23v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r24v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r25v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r26v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v3, types: [java.util.ArrayList] */
    public /* synthetic */ SceneStateInfo(List list, List list2, List list3, List list4, List list5, List list6, List list7, List list8, List list9, RectF rectF, a aVar, List list10, float f10, float f11, float f12, int i6, f fVar) {
        ?? arrayList;
        ?? arrayList2;
        ?? arrayList3;
        ?? arrayList4;
        ?? arrayList5;
        ?? arrayList6;
        ?? arrayList7;
        ?? arrayList8;
        ?? arrayList9;
        a aVar2;
        float f13;
        List list11;
        if ((i6 & 1) != 0) {
            arrayList = new ArrayList(3);
            for (int i10 = 0; i10 < 3; i10++) {
                arrayList.add(new RectF());
            }
        } else {
            arrayList = list;
        }
        if ((i6 & 2) != 0) {
            arrayList2 = new ArrayList(3);
            for (int i11 = 0; i11 < 3; i11++) {
                arrayList2.add(new RectF());
            }
        } else {
            arrayList2 = list2;
        }
        if ((i6 & 4) != 0) {
            arrayList3 = new ArrayList(3);
            for (int i12 = 0; i12 < 3; i12++) {
                arrayList3.add(new RectF());
            }
        } else {
            arrayList3 = list3;
        }
        if ((i6 & 8) != 0) {
            arrayList4 = new ArrayList(3);
            for (int i13 = 0; i13 < 3; i13++) {
                arrayList4.add(new RectF());
            }
        } else {
            arrayList4 = list4;
        }
        if ((i6 & 16) != 0) {
            arrayList5 = new ArrayList(3);
            for (int i14 = 0; i14 < 3; i14++) {
                arrayList5.add(new RectF());
            }
        } else {
            arrayList5 = list5;
        }
        if ((i6 & 32) != 0) {
            arrayList6 = new ArrayList(3);
            for (int i15 = 0; i15 < 3; i15++) {
                arrayList6.add(new RectF());
            }
        } else {
            arrayList6 = list6;
        }
        if ((i6 & 64) != 0) {
            arrayList7 = new ArrayList(3);
            for (int i16 = 0; i16 < 3; i16++) {
                arrayList7.add(new RectF());
            }
        } else {
            arrayList7 = list7;
        }
        if ((i6 & 128) != 0) {
            arrayList8 = new ArrayList(3);
            for (int i17 = 0; i17 < 3; i17++) {
                arrayList8.add(new RectF());
            }
        } else {
            arrayList8 = list8;
        }
        if ((i6 & 256) != 0) {
            arrayList9 = new ArrayList(3);
            for (int i18 = 0; i18 < 3; i18++) {
                arrayList9.add(new RectF());
            }
        } else {
            arrayList9 = list9;
        }
        RectF rectF2 = (i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? new RectF() : rectF;
        a aVar3 = (i6 & 1024) != 0 ? AnonymousClass10.INSTANCE : aVar;
        if ((i6 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0) {
            ArrayList arrayList10 = new ArrayList(3);
            int i19 = 0;
            for (int i20 = 3; i19 < i20; i20 = 3) {
                float[] fArr = new float[8];
                a aVar4 = aVar3;
                for (int i21 = 0; i21 < 8; i21++) {
                    fArr[i21] = 0.0f;
                }
                arrayList10.add(fArr);
                i19++;
                aVar3 = aVar4;
            }
            aVar2 = aVar3;
            f13 = 0.0f;
            list11 = arrayList10;
        } else {
            aVar2 = aVar3;
            f13 = 0.0f;
            list11 = list10;
        }
        this(arrayList, arrayList2, arrayList3, arrayList4, arrayList5, arrayList6, arrayList7, arrayList8, arrayList9, rectF2, aVar2, list11, (i6 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? f13 : f10, (i6 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? f13 : f11, (i6 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) == 0 ? f12 : f13);
    }
}
