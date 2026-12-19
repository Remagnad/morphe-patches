package com.honeyspace.transition.utils;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.res.Resources;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.RemoteAnimationTarget;
import android.view.View;
import android.view.animation.Interpolator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskScene.AutoFitType;
import com.honeyspace.ui.common.taskScene.FitType;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import gi.k;
import java.util.ArrayList;
import kotlin.jvm.internal.f;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class TransitionUtils {
    private static final float EPSILON = 1.0E-4f;
    private static final int INVALID_RESOURCE_HANDLE = -1;
    private static final String LAUNCHER_PACKAGE_NAME = "com.sec.android.app.launcher";
    private static int screenHeight;
    private static int screenWidth;
    public static final Companion Companion = new Companion(null);
    private static final String tag = "TransitionUtils";
    private static final String LAUNCHER_CLASS_NAME = "com.sec.android.app.launcher.Launcher";
    private static final ComponentName launcherComponentName = new ComponentName("com.sec.android.app.launcher", LAUNCHER_CLASS_NAME);

    public static final class Companion implements LogTag {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ boolean areAllTargetsTranslucent$default(Companion companion, RemoteAnimationTarget[] remoteAnimationTargetArr, int i6, int i10, Object obj) {
            if ((i10 & 2) != 0) {
                i6 = 0;
            }
            return companion.areAllTargetsTranslucent(remoteAnimationTargetArr, i6);
        }

        private final float getProgress(float f10, float f11, float f12) {
            return Math.abs(f10 - f11) / Math.abs(f12 - f11);
        }

        private final Rect getScreenSize(int i6) {
            return i6 % 2 == 1 ? new Rect(0, 0, getScreenHeight(), getScreenWidth()) : new Rect(0, 0, getScreenWidth(), getScreenHeight());
        }

        private final Rect getTargetSize(RemoteAnimationTarget remoteAnimationTarget, int i6) {
            Rect rect = new Rect(remoteAnimationTarget.screenSpaceBounds);
            if (remoteAnimationTarget.localBounds != null) {
                rect.set(remoteAnimationTarget.localBounds);
            } else {
                rect.offsetTo(remoteAnimationTarget.position.x, remoteAnimationTarget.position.y);
            }
            if (i6 != 0) {
                if (i6 % 2 == 1) {
                    rotateBounds$transition_release(rect, getScreenHeight(), getScreenWidth(), 4 - i6);
                } else {
                    rotateBounds$transition_release(rect, getScreenWidth(), getScreenHeight(), 4 - i6);
                }
            }
            return rect;
        }

        public static /* synthetic */ Rect getWindowTargetBounds$default(Companion companion, RemoteAnimationTarget[] remoteAnimationTargetArr, int i6, int i10, boolean z2, int i11, Object obj) {
            if ((i11 & 4) != 0) {
                i10 = 0;
            }
            if ((i11 & 8) != 0) {
                z2 = false;
            }
            return companion.getWindowTargetBounds(remoteAnimationTargetArr, i6, i10, z2);
        }

        private final int pxFromDp(float f10, DisplayMetrics displayMetrics) {
            return pxFromDp(f10, displayMetrics, 1.0f);
        }

        private final int roundPxValueFromFloat(float f10) {
            double d3 = f10;
            if (Math.abs(0.5f - ((float) (d3 - Math.floor(d3)))) < TransitionUtils.EPSILON) {
                f10 += TransitionUtils.EPSILON;
            }
            return tm.a.m0(f10);
        }

        public final boolean areAllTargetsTranslucent(RemoteAnimationTarget[] remoteAnimationTargetArr, int i6) {
            boolean z2 = true;
            if (remoteAnimationTargetArr != null) {
                for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
                    if (remoteAnimationTarget.mode == i6) {
                        z2 = remoteAnimationTarget.isTranslucent;
                    }
                    if (!z2) {
                        break;
                    }
                }
            }
            LogTagBuildersKt.info(this, "areAllTargetsTranslucent - " + z2);
            return z2;
        }

        public final float boundToRange(float f10, float f11, float f12) {
            return Math.max(f11, Math.min(f10, f12));
        }

        public final RectF getCroppedInset(RemoteAnimationTarget remoteAnimationTarget, float f10) {
            k.m(remoteAnimationTarget, "<this>");
            Rect rect = remoteAnimationTarget.localBounds;
            k.l(rect, "localBounds");
            Rect rect2 = remoteAnimationTarget.contentInsets;
            k.l(rect2, "contentInsets");
            RectF srcShrinkCropBounds$default = FitType.getSrcShrinkCropBounds$default(AutoFitType.INSTANCE, new RectF(TaskSceneExtensionKt.insets(rect, rect2)), f10, 0, 4, null);
            Rect rect3 = remoteAnimationTarget.localBounds;
            k.l(rect3, "localBounds");
            return TaskSceneExtensionKt.between(new RectF(rect3), srcShrinkCropBounds$default);
        }

        public final int getDimenByName(String str, Resources resources, int i6) {
            k.m(resources, "res");
            int identifier = resources.getIdentifier(str, "dimen", "android");
            return identifier != 0 ? resources.getDimensionPixelSize(identifier) : pxFromDp(i6, resources.getDisplayMetrics());
        }

        public final int getRotationChange(RemoteAnimationTarget[] remoteAnimationTargetArr, int i6, int i10) {
            RemoteAnimationTarget remoteAnimationTarget;
            if (remoteAnimationTargetArr != null) {
                int length = remoteAnimationTargetArr.length;
                int i11 = 0;
                while (true) {
                    if (i11 >= length) {
                        remoteAnimationTarget = null;
                        break;
                    }
                    remoteAnimationTarget = remoteAnimationTargetArr[i11];
                    if (remoteAnimationTarget.mode == i6) {
                        break;
                    }
                    i11++;
                }
                if (remoteAnimationTarget != null) {
                    int displayRotation = remoteAnimationTarget.taskInfo.configuration.windowConfiguration.getDisplayRotation();
                    int i12 = displayRotation - i10;
                    LogTagBuildersKt.info(this, "[getRotationChange] home-" + i10 + ", app-" + displayRotation);
                    return i12 < 0 ? i12 + 4 : i12;
                }
            }
            return 0;
        }

        public final int getScreenHeight() {
            return TransitionUtils.screenHeight;
        }

        public final int getScreenWidth() {
            return TransitionUtils.screenWidth;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return TransitionUtils.tag;
        }

        public final Rect getWindowTargetBounds(RemoteAnimationTarget[] remoteAnimationTargetArr, int i6, int i10, boolean z2) {
            boolean z3 = !z2;
            if (remoteAnimationTargetArr != null) {
                ArrayList arrayList = new ArrayList();
                for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
                    if (remoteAnimationTarget.mode == z3) {
                        arrayList.add(remoteAnimationTarget);
                    }
                }
                Rect screenSize = (arrayList.size() > 1 || arrayList.isEmpty()) ? TransitionUtils.Companion.getScreenSize(i10) : TransitionUtils.Companion.getTargetSize((RemoteAnimationTarget) m.H0(arrayList), i6);
                if (screenSize != null) {
                    return screenSize;
                }
            }
            return getScreenSize(i10);
        }

        public final void init(View view) {
            k.m(view, "target");
            setScreenWidth(view.getRootView().getWidth());
            setScreenHeight(view.getRootView().getHeight());
        }

        public final boolean isLauncherClosing(RemoteAnimationTarget[] remoteAnimationTargetArr) {
            if (remoteAnimationTargetArr == null) {
                return false;
            }
            x0.f fVarO = zn.a.O(remoteAnimationTargetArr);
            while (fVarO.hasNext()) {
                RemoteAnimationTarget remoteAnimationTarget = (RemoteAnimationTarget) fVarO.next();
                if (remoteAnimationTarget.mode == 1) {
                    ActivityManager.RunningTaskInfo runningTaskInfo = remoteAnimationTarget.taskInfo;
                    if (k.d(runningTaskInfo != null ? runningTaskInfo.topActivity : null, TransitionUtils.launcherComponentName)) {
                        return true;
                    }
                }
            }
            return false;
        }

        public final float mapBoundToRange(float f10, float f11, float f12, float f13, float f14, Interpolator interpolator) {
            float fBoundToRange = boundToRange(f10, f11, f12);
            k.j(interpolator);
            return mapToRange(fBoundToRange, f11, f12, f13, f14, interpolator);
        }

        public final float mapRange(float f10, float f11, float f12) {
            return com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11);
        }

        public final float mapToRange(float f10, float f11, float f12, float f13, float f14, Interpolator interpolator) {
            k.m(interpolator, "interpolator");
            if (!(f11 == f12)) {
                if (!(f13 == f14)) {
                    return mapRange(interpolator.getInterpolation(getProgress(f10, f11, f12)), f13, f14);
                }
            }
            LogTagBuildersKt.debug(this, "mapToRange: range has 0 length");
            return f13;
        }

        public final void rotateBounds$transition_release(Rect rect, int i6, int i10, int i11) {
            k.m(rect, "inOutBounds");
            int i12 = ((i11 % 4) + 4) % 4;
            int i13 = rect.left;
            if (i12 == 1) {
                rect.left = rect.top;
                rect.top = i6 - rect.right;
                rect.right = rect.bottom;
                rect.bottom = i6 - i13;
                return;
            }
            if (i12 == 2) {
                rect.left = i6 - rect.right;
                rect.right = i6 - i13;
            } else {
                if (i12 != 3) {
                    return;
                }
                rect.left = i10 - rect.bottom;
                rect.bottom = rect.right;
                rect.right = i10 - rect.top;
                rect.top = i13;
            }
        }

        public final void scaleRectAboutCenter(Rect rect, float f10) {
            k.m(rect, "r");
            if (f10 == 1.0f) {
                return;
            }
            int iCenterX = rect.centerX();
            int iCenterY = rect.centerY();
            rect.offset(-iCenterX, -iCenterY);
            rect.left = (int) ((rect.left * f10) + 0.5f);
            rect.top = (int) ((rect.top * f10) + 0.5f);
            rect.right = (int) ((rect.right * f10) + 0.5f);
            rect.bottom = (int) ((rect.bottom * f10) + 0.5f);
            rect.offset(iCenterX, iCenterY);
        }

        public final void scaleRectFAboutCenter(RectF rectF, float f10) {
            k.m(rectF, "r");
            scaleRectFAboutCenter(rectF, f10, f10);
        }

        public final void setScreenHeight(int i6) {
            TransitionUtils.screenHeight = i6;
        }

        public final void setScreenWidth(int i6) {
            TransitionUtils.screenWidth = i6;
        }

        public final Matrix transformMatrix(RectF rectF, int i6) {
            k.m(rectF, "windowBounds");
            Matrix matrix = new Matrix();
            if (i6 == 1) {
                matrix.postRotate(-90.0f);
                matrix.postTranslate(0.0f, rectF.width());
            } else if (i6 == 2) {
                matrix.postRotate(180.0f);
                matrix.postTranslate(rectF.height(), rectF.width());
            } else if (i6 == 3) {
                matrix.postRotate(90.0f);
                matrix.postTranslate(rectF.height(), 0.0f);
            }
            return matrix;
        }

        private final int pxFromDp(float f10, DisplayMetrics displayMetrics, float f11) {
            float fApplyDimension = TypedValue.applyDimension(1, f10, displayMetrics) * f11;
            if (f10 < 0.0f) {
                return -1;
            }
            return roundPxValueFromFloat(fApplyDimension);
        }

        public final void scaleRectFAboutCenter(RectF rectF, float f10, float f11) {
            k.m(rectF, "r");
            float fCenterX = rectF.centerX();
            float fCenterY = rectF.centerY();
            rectF.offset(-fCenterX, -fCenterY);
            rectF.left *= f10;
            rectF.top *= f11;
            rectF.right *= f10;
            rectF.bottom *= f11;
            rectF.offset(fCenterX, fCenterY);
        }
    }
}
