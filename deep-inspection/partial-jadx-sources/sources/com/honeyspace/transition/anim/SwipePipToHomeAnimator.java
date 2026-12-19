package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.animation.RectEvaluator;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Insets;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.SystemProperties;
import android.util.Log;
import android.view.SurfaceControl;
import android.view.View;
import android.window.PictureInPictureSurfaceTransaction;
import com.android.systemui.shared.pip.PipSurfaceTransactionHelper;
import com.android.systemui.shared.system.InteractionJankMonitorWrapper;
import com.android.wm.shell.pip.h;
import com.android.wm.shell.pip.i;
import com.android.wm.shell.pip.j;

/* JADX INFO: loaded from: classes.dex */
public class SwipePipToHomeAnimator extends RectFSpringAnim {
    private static final float END_PROGRESS = 1.0f;
    private static final String TAG = "SwipePipToHomeAnimator";
    private static final float WALLPAPER_SCALE_MAX = 1.1f;
    private final Rect mAppBounds;
    private final ComponentName mComponentName;
    private final Rect mCurrentBounds;
    private final RectF mCurrentBoundsF;
    private final Rect mDestinationBounds;
    private final Rect mDestinationBoundsTransformed;
    private final int mFromRotation;
    private boolean mHasAnimationEnded;
    private final Matrix mHomeToWindowPositionMap;
    private final RectEvaluator mInsetsEvaluator;
    private final SurfaceControl mLeash;
    private j mPipContentOverlay;
    private final Rect mSourceHintRectInsets;
    private final Rect mSourceInsets;
    private final Rect mSourceRectHint;
    private final Rect mStartBounds;
    private final PipSurfaceTransactionHelper mSurfaceTransactionHelper;
    private final int mTaskId;
    private final SurfaceControl mWallpaper;

    public static class Builder {
        private Rect mAppBounds;
        private int mAppIconSizePx;
        private View mAttachedView;
        private ComponentName mComponentName;
        private Context mContext;
        private int mCornerRadius;
        private Rect mDestinationBounds;
        private Rect mDisplayCutoutInsets;
        private Matrix mHomeToWindowPositionMap;
        private SurfaceControl mLeash;
        private int mShadowRadius;
        private Rect mSourceRectHint;
        private RectF mStartBounds;
        private int mTaskId;
        private SurfaceControl mWallpaper;
        private int mFromRotation = 0;
        private final Rect mDestinationBoundsTransformed = new Rect();

        public SwipePipToHomeAnimator build() {
            Rect rect;
            if (this.mDestinationBoundsTransformed.isEmpty()) {
                this.mDestinationBoundsTransformed.set(this.mDestinationBounds);
            }
            Rect rect2 = this.mSourceRectHint;
            if (rect2 != null && (rect = this.mDisplayCutoutInsets) != null) {
                int i6 = this.mFromRotation;
                if (i6 == 1) {
                    rect2.offset(rect.left, rect.top);
                } else if (i6 == 3) {
                    this.mAppBounds.inset(Insets.of(rect));
                }
            }
            return new SwipePipToHomeAnimator(this.mContext, this.mTaskId, this.mComponentName, this.mAppIconSizePx, this.mLeash, this.mSourceRectHint, this.mAppBounds, this.mHomeToWindowPositionMap, this.mStartBounds, this.mDestinationBounds, this.mFromRotation, this.mDestinationBoundsTransformed, this.mCornerRadius, this.mShadowRadius, this.mAttachedView, this.mWallpaper, 0);
        }

        public Builder setAppBounds(Rect rect) {
            this.mAppBounds = new Rect(rect);
            return this;
        }

        public Builder setAppIconSizePx(int i6) {
            this.mAppIconSizePx = i6;
            return this;
        }

        public Builder setAttachedView(View view) {
            this.mAttachedView = view;
            return this;
        }

        public Builder setComponentName(ComponentName componentName) {
            this.mComponentName = componentName;
            return this;
        }

        public Builder setContext(Context context) {
            this.mContext = context;
            return this;
        }

        public Builder setCornerRadius(int i6) {
            this.mCornerRadius = i6;
            return this;
        }

        public Builder setDestinationBounds(Rect rect) {
            this.mDestinationBounds = new Rect(rect);
            return this;
        }

        public Builder setFromRotation(Matrix matrix, int i6, Rect rect) {
            if (i6 != 1 && i6 != 3) {
                Log.wtf(SwipePipToHomeAnimator.TAG, "Not a supported rotation, rotation=" + i6);
                return this;
            }
            RectF rectF = new RectF(this.mDestinationBounds);
            matrix.mapRect(rectF, new RectF(this.mDestinationBounds));
            rectF.round(this.mDestinationBoundsTransformed);
            this.mFromRotation = i6;
            if (rect != null) {
                this.mDisplayCutoutInsets = new Rect(rect);
            }
            return this;
        }

        public Builder setHomeToWindowPositionMap(Matrix matrix) {
            this.mHomeToWindowPositionMap = new Matrix(matrix);
            return this;
        }

        public Builder setLeash(SurfaceControl surfaceControl) {
            this.mLeash = surfaceControl;
            return this;
        }

        public Builder setShadowRadius(int i6) {
            this.mShadowRadius = i6;
            return this;
        }

        public Builder setSourceRectHint(Rect rect) {
            this.mSourceRectHint = new Rect(rect);
            return this;
        }

        public Builder setStartBounds(RectF rectF) {
            this.mStartBounds = new RectF(rectF);
            return this;
        }

        public Builder setTaskId(int i6) {
            this.mTaskId = i6;
            return this;
        }

        public Builder setWallpaper(SurfaceControl surfaceControl) {
            this.mWallpaper = surfaceControl;
            return this;
        }
    }

    public static class RotatedPosition {
        private final float degree;
        private final float positionX;
        private final float positionY;

        public /* synthetic */ RotatedPosition(float f10, float f11, float f12, int i6) {
            this(f10, f11, f12);
        }

        private RotatedPosition(float f10, float f11, float f12) {
            this.degree = f10;
            this.positionX = f11;
            this.positionY = f12;
        }
    }

    public /* synthetic */ SwipePipToHomeAnimator(Context context, int i6, ComponentName componentName, int i10, SurfaceControl surfaceControl, Rect rect, Rect rect2, Matrix matrix, RectF rectF, Rect rect3, int i11, Rect rect4, int i12, int i13, View view, SurfaceControl surfaceControl2, int i14) {
        this(context, i6, componentName, i10, surfaceControl, rect, rect2, matrix, rectF, rect3, i11, rect4, i12, i13, view, surfaceControl2);
    }

    private Drawable getIconDrawable(Context context) {
        return new ColorDrawable(-1);
    }

    private RotatedPosition getRotatedPosition(float f10) {
        int i6;
        int i10;
        float f11;
        float f12;
        float f13;
        float f14;
        if (h5.d.f12735a) {
            if (this.mFromRotation == 1) {
                float f15 = 1.0f - f10;
                f12 = (-90.0f) * f15;
                Rect rect = this.mDestinationBoundsTransformed;
                int i11 = rect.left;
                Rect rect2 = this.mStartBounds;
                int i12 = rect2.left;
                f11 = ((i11 - i12) * f10) + i12;
                int i13 = rect.top;
                int i14 = rect2.top;
                f13 = (f10 * (i13 - i14)) + i14;
                f14 = rect2.bottom * f15;
            } else {
                float f16 = 1.0f - f10;
                Rect rect3 = this.mDestinationBoundsTransformed;
                int i15 = rect3.left;
                Rect rect4 = this.mStartBounds;
                int i16 = rect4.left;
                float f17 = (rect4.right * f16) + ((i15 - i16) * f10) + i16;
                i6 = rect3.top;
                i10 = rect4.top;
                f12 = 90.0f * f16;
                f11 = f17;
            }
            return new RotatedPosition(f12, f11, f14 + f13, 0);
        }
        if (this.mFromRotation == 1) {
            f12 = (-90.0f) * f10;
            Rect rect5 = this.mDestinationBoundsTransformed;
            int i17 = rect5.left;
            Rect rect6 = this.mStartBounds;
            int i18 = rect6.left;
            f11 = ((i17 - i18) * f10) + i18;
            i6 = rect5.bottom;
            i10 = rect6.top;
        } else {
            Rect rect7 = this.mDestinationBoundsTransformed;
            int i19 = rect7.right;
            Rect rect8 = this.mStartBounds;
            int i20 = rect8.left;
            i6 = rect7.top;
            i10 = rect8.top;
            f11 = ((i19 - i20) * f10) + i20;
            f12 = 90.0f * f10;
        }
        f13 = f10 * (i6 - i10);
        f14 = i10;
        return new RotatedPosition(f12, f11, f14 + f13, 0);
    }

    private Rect makeSourceHintRectInsets() {
        Rect rect = this.mSourceRectHint;
        int i6 = rect.left;
        Rect rect2 = this.mAppBounds;
        return new Rect(i6 - rect2.left, rect.top - rect2.top, rect2.right - rect.right, rect2.bottom - rect.bottom);
    }

    private Rect makeSourceRectHint() {
        int iWidth = this.mDestinationBounds.width();
        int iHeight = this.mDestinationBounds.height();
        if (iHeight > 0) {
            iWidth = (this.mAppBounds.height() * iWidth) / iHeight;
        }
        if (iHeight > 0) {
            iHeight = this.mAppBounds.height();
        }
        return new Rect(0, 0, iWidth, iHeight);
    }

    private PictureInPictureSurfaceTransaction onAnimationScale(float f10, SurfaceControl.Transaction transaction, Rect rect) {
        int i6 = this.mFromRotation;
        if (i6 != 1 && i6 != 3) {
            return this.mSurfaceTransactionHelper.scale(transaction, this.mLeash, this.mAppBounds, rect);
        }
        RotatedPosition rotatedPosition = getRotatedPosition(f10);
        return this.mSurfaceTransactionHelper.scale(transaction, this.mLeash, this.mAppBounds, rect, rotatedPosition.degree, rotatedPosition.positionX, rotatedPosition.positionY);
    }

    private PictureInPictureSurfaceTransaction onAnimationScaleAndCrop(float f10, SurfaceControl.Transaction transaction, Rect rect) {
        Rect rectEvaluate = this.mInsetsEvaluator.evaluate(f10, this.mSourceInsets, this.mSourceHintRectInsets);
        int i6 = this.mFromRotation;
        if (i6 != 1 && i6 != 3) {
            return this.mSurfaceTransactionHelper.scaleAndCrop(transaction, this.mLeash, this.mSourceRectHint, this.mAppBounds, rect, rectEvaluate, f10);
        }
        RotatedPosition rotatedPosition = getRotatedPosition(f10);
        return this.mSurfaceTransactionHelper.scaleAndRotate(transaction, this.mLeash, this.mAppBounds, rect, rectEvaluate, rotatedPosition.degree, rotatedPosition.positionX, rotatedPosition.positionY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onAnimationUpdate(RectF rectF, float f10) {
        if (this.mHasAnimationEnded) {
            return;
        }
        SurfaceControl.Transaction transactionNewSurfaceControlTransaction = PipSurfaceTransactionHelper.newSurfaceControlTransaction();
        this.mHomeToWindowPositionMap.mapRect(this.mCurrentBoundsF, rectF);
        onAnimationUpdate(transactionNewSurfaceControlTransaction, this.mCurrentBoundsF, f10);
        if (this.mWallpaper != null) {
            SurfaceControl.Transaction transactionNewSurfaceControlTransaction2 = PipSurfaceTransactionHelper.newSurfaceControlTransaction();
            onWallpaperScaleUpdate(transactionNewSurfaceControlTransaction2, f10);
            transactionNewSurfaceControlTransaction.merge(transactionNewSurfaceControlTransaction2);
        }
        transactionNewSurfaceControlTransaction.apply();
    }

    private PictureInPictureSurfaceTransaction onWallpaperScaleUpdate(SurfaceControl.Transaction transaction, float f10) {
        float f11 = WALLPAPER_SCALE_MAX - (f10 * 0.1f);
        int iMax = Math.max((int) (this.mAppBounds.width() * f11), this.mAppBounds.width());
        int iMax2 = Math.max((int) (this.mAppBounds.height() * f11), this.mAppBounds.height());
        Rect rect = new Rect(this.mAppBounds);
        rect.left = (-Math.abs(iMax - this.mAppBounds.width())) / 2;
        int i6 = (-Math.abs(iMax2 - this.mAppBounds.height())) / 2;
        rect.top = i6;
        rect.right = rect.left + iMax;
        rect.bottom = i6 + iMax2;
        return this.mSurfaceTransactionHelper.scale(transaction, this.mWallpaper, this.mAppBounds, rect);
    }

    public ComponentName getComponentName() {
        return this.mComponentName;
    }

    public SurfaceControl getContentOverlay() {
        j jVar = this.mPipContentOverlay;
        if (jVar == null) {
            return null;
        }
        return jVar.f4920a;
    }

    public Rect getDestinationBounds() {
        return this.mDestinationBounds;
    }

    public PictureInPictureSurfaceTransaction getFinishTransaction() {
        PictureInPictureSurfaceTransaction pictureInPictureSurfaceTransactionOnAnimationUpdate = onAnimationUpdate(PipSurfaceTransactionHelper.newSurfaceControlTransaction(), new RectF(this.mDestinationBounds), 1.0f);
        pictureInPictureSurfaceTransactionOnAnimationUpdate.setShouldDisableCanAffectSystemUiFlags(true);
        return pictureInPictureSurfaceTransactionOnAnimationUpdate;
    }

    public int getTaskId() {
        return this.mTaskId;
    }

    private SwipePipToHomeAnimator(Context context, int i6, ComponentName componentName, int i10, SurfaceControl surfaceControl, Rect rect, Rect rect2, Matrix matrix, RectF rectF, Rect rect3, int i11, Rect rect4, int i12, int i13, final View view, SurfaceControl surfaceControl2) {
        super(new RectFSpringAnim.DefaultSpringConfig(context, rectF, new RectF(rect4), rect2.height()));
        Rect rect5 = new Rect();
        this.mSourceRectHint = rect5;
        Rect rect6 = new Rect();
        this.mAppBounds = rect6;
        Matrix matrix2 = new Matrix();
        this.mHomeToWindowPositionMap = matrix2;
        Rect rect7 = new Rect();
        this.mStartBounds = rect7;
        this.mCurrentBoundsF = new RectF();
        this.mCurrentBounds = new Rect();
        Rect rect8 = new Rect();
        this.mDestinationBounds = rect8;
        this.mInsetsEvaluator = new RectEvaluator(new Rect());
        this.mSourceInsets = new Rect();
        Rect rect9 = new Rect();
        this.mDestinationBoundsTransformed = rect9;
        this.mTaskId = i6;
        this.mComponentName = componentName;
        this.mLeash = surfaceControl;
        rect6.set(rect2);
        matrix2.set(matrix);
        rectF.round(rect7);
        rect8.set(rect3);
        this.mFromRotation = i11;
        rect9.set(rect4);
        this.mSurfaceTransactionHelper = new PipSurfaceTransactionHelper(i12, i13);
        this.mWallpaper = surfaceControl2;
        Rect rect10 = (rect == null || (rect.width() >= rect3.width() && rect.height() >= rect3.height())) ? rect : null;
        if (rect10 == null) {
            rect5.set(makeSourceRectHint());
            this.mSourceHintRectInsets = makeSourceHintRectInsets();
            if (SystemProperties.getBoolean("persist.wm.debug.enable_pip_app_icon_overlay", false)) {
                this.mPipContentOverlay = new h(view.getContext(), rect6, getIconDrawable(context), i10);
            } else {
                this.mPipContentOverlay = new i(view.getContext());
            }
            this.mPipContentOverlay.a(new SurfaceControl.Transaction(), surfaceControl);
        } else {
            rect5.set(rect10);
            this.mSourceHintRectInsets = new Rect(rect10.left - rect2.left, rect10.top - rect2.top, rect2.right - rect10.right, rect2.bottom - rect10.bottom);
        }
        addAnimatorListener(new AnimationSuccessListener() { // from class: com.honeyspace.transition.anim.SwipePipToHomeAnimator.1
            @Override // com.honeyspace.transition.anim.AnimationSuccessListener, android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                super.onAnimationCancel(animator);
                InteractionJankMonitorWrapper.cancel(10);
            }

            @Override // com.honeyspace.transition.anim.AnimationSuccessListener, android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (SwipePipToHomeAnimator.this.mHasAnimationEnded) {
                    return;
                }
                super.onAnimationEnd(animator);
                SwipePipToHomeAnimator.this.mHasAnimationEnded = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                InteractionJankMonitorWrapper.begin(view, 10);
                super.onAnimationStart(animator);
            }

            @Override // com.honeyspace.transition.anim.AnimationSuccessListener
            public void onAnimationSuccess(Animator animator) {
                InteractionJankMonitorWrapper.end(10);
            }
        });
        addOnUpdateListener(new RectFSpringAnim.OnUpdateListener() { // from class: com.honeyspace.transition.anim.SwipePipToHomeAnimator.2
            @Override // com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
            public void onCancel() {
            }

            @Override // com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
            public void onUpdate(RectF rectF2, float f10) {
                SwipePipToHomeAnimator.this.onAnimationUpdate(rectF2, f10);
            }
        });
    }

    private PictureInPictureSurfaceTransaction onAnimationUpdate(SurfaceControl.Transaction transaction, RectF rectF, float f10) {
        rectF.round(this.mCurrentBounds);
        j jVar = this.mPipContentOverlay;
        if (jVar != null) {
            jVar.b(f10, transaction, this.mCurrentBounds);
        }
        if (this.mSourceHintRectInsets == null) {
            return onAnimationScale(f10, transaction, this.mCurrentBounds);
        }
        return onAnimationScaleAndCrop(f10, transaction, this.mCurrentBounds);
    }
}
