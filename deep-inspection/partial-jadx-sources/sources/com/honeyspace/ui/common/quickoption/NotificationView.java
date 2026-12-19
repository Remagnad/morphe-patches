package com.honeyspace.ui.common.quickoption;

import android.animation.Animator;
import android.animation.ObjectAnimator;
import android.app.Notification;
import android.content.Context;
import android.graphics.PointF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.Icon;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.QuickoptionNotificationBinding;
import com.honeyspace.ui.common.di.UiCommonEntryPoint;
import com.honeyspace.ui.common.di.UiCommonInjector;
import com.honeyspace.ui.common.entity.HoneyPot;
import dagger.hilt.EntryPoints;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class NotificationView extends LinearLayout implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int OPAQUE_BACKGROUND_ALPHA = 255;
    private static final int VELOCITY_UNITS = 1000;
    private final d binding$delegate;
    private final d content$delegate;
    private HoneyPot honeyPot;
    private final d iconView$delegate;
    private boolean isClick;
    private GradientDrawable mBackground;
    private final float maxFlingVelocity;
    private final d notification$delegate;

    @Inject
    public NotificationManager notificationManager;

    @Inject
    public QuickOptionColorUtils quickOptionColorUtils;
    private final int releaseVelocity;

    @Inject
    public SALogging saLogging;
    private PointF swipeEndPoint;
    private PointF swipeStartPoint;
    private final String tag;
    private final d title$delegate;
    private VelocityTracker velocityTracker;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public /* synthetic */ NotificationView(Context context, AttributeSet attributeSet, int i6, f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    private final void cancel(StatusBarNotification statusBarNotification) {
        getNotificationManager().cancelNotification(statusBarNotification);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelNotification() {
        cancel(getNotification());
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        QuickOptionLoggerHelper quickOptionLoggerHelper = QuickOptionLoggerHelper.INSTANCE;
        HoneyPot honeyPot = this.honeyPot;
        if (honeyPot != null) {
            SALogging.insertEventLog$default(saLogging, context, quickOptionLoggerHelper.getScreenIdForQuickOptions(honeyPot), SALogging.Constants.Event.DISMISS_NOTIFICATION, 0L, null, null, 56, null);
        } else {
            k.Z("honeyPot");
            throw null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final QuickoptionNotificationBinding getBinding() {
        return (QuickoptionNotificationBinding) this.binding$delegate.getValue();
    }

    private final TextView getContent() {
        return (TextView) this.content$delegate.getValue();
    }

    private final float getEndValue() {
        float f10 = this.swipeEndPoint.x - this.swipeStartPoint.x;
        int width = getWidth();
        if (f10 <= 0.0f) {
            width = -width;
        }
        return width;
    }

    private final View getIconView() {
        return (View) this.iconView$delegate.getValue();
    }

    private final StatusBarNotification getNotification() {
        return (StatusBarNotification) this.notification$delegate.getValue();
    }

    private final float getSwipeVelocity(VelocityTracker velocityTracker) {
        velocityTracker.computeCurrentVelocity(1000, this.maxFlingVelocity);
        return velocityTracker.getXVelocity();
    }

    private final TextView getTitle() {
        return (TextView) this.title$delegate.getValue();
    }

    private final boolean isClearNotification() {
        return Math.abs(getTranslationX()) > ((float) Math.abs(getWidth() / 2)) || getSwipeVelocity(this.velocityTracker) > ((float) this.releaseVelocity);
    }

    private final void onSwipeEnd() {
        final boolean zIsClearNotification = isClearNotification();
        Property property = View.TRANSLATION_X;
        float[] fArr = new float[1];
        fArr[0] = zIsClearNotification ? getEndValue() : 0.0f;
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, (Property<NotificationView, Float>) property, fArr);
        k.l(objectAnimatorOfFloat, "onSwipeEnd$lambda$9$lambda$8");
        objectAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.quickoption.NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                if (zIsClearNotification) {
                    this.cancelNotification();
                }
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
            }
        });
        objectAnimatorOfFloat.start();
    }

    private final void resetFactor() {
        this.velocityTracker.recycle();
        this.swipeStartPoint = new PointF(0.0f, 0.0f);
        this.swipeEndPoint = new PointF(0.0f, 0.0f);
        this.isClick = true;
    }

    private final void updateSwipeTranslation(MotionEvent motionEvent) {
        setTranslationX(motionEvent.getRawX() - this.swipeStartPoint.x);
    }

    public final NotificationManager getNotificationManager() {
        NotificationManager notificationManager = this.notificationManager;
        if (notificationManager != null) {
            return notificationManager;
        }
        k.Z("notificationManager");
        throw null;
    }

    public final QuickOptionColorUtils getQuickOptionColorUtils() {
        QuickOptionColorUtils quickOptionColorUtils = this.quickOptionColorUtils;
        if (quickOptionColorUtils != null) {
            return quickOptionColorUtils;
        }
        k.Z("quickOptionColorUtils");
        throw null;
    }

    public final SALogging getSaLogging() {
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            return sALogging;
        }
        k.Z("saLogging");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void inject(HoneyPot honeyPot) {
        k.m(honeyPot, "honeyPot");
        HoneyComponent hiltComponent = honeyPot.getHiltComponent();
        if (hiltComponent != null) {
            ((UiCommonEntryPoint) EntryPoints.get(hiltComponent, UiCommonEntryPoint.class)).inject(this);
        }
        Object daggerComponent = honeyPot.getDaggerComponent();
        if (daggerComponent != null) {
            UiCommonInjector uiCommonInjector = daggerComponent instanceof UiCommonInjector ? (UiCommonInjector) daggerComponent : null;
            if (uiCommonInjector != null) {
                uiCommonInjector.inject(this);
            }
        }
        this.honeyPot = honeyPot;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        Drawable drawableLoadDrawable;
        super.onAttachedToWindow();
        Notification notification = getNotification().getNotification();
        Bundle bundle = notification.extras;
        getTitle().setText(bundle.getCharSequence("android.title"));
        getContent().setText(bundle.getCharSequence("android.text"));
        View iconView = getIconView();
        Icon largeIcon = notification.getLargeIcon();
        if (largeIcon == null || (drawableLoadDrawable = largeIcon.loadDrawable(getContext())) == null) {
            Icon smallIcon = notification.getSmallIcon();
            if (smallIcon == null || (drawableLoadDrawable = smallIcon.loadDrawable(getContext())) == null) {
                drawableLoadDrawable = null;
            } else {
                drawableLoadDrawable.mutate();
                drawableLoadDrawable.setTintList(null);
                IconPalette iconPalette = IconPalette.INSTANCE;
                Context context = getContext();
                k.l(context, "context");
                drawableLoadDrawable.setTint(iconPalette.resolveContrastColor(context, notification.color, r0.a.j(getQuickOptionColorUtils().getForegroundColor(), 255)));
            }
        }
        iconView.setBackground(drawableLoadDrawable);
        GradientDrawable gradientDrawable = new GradientDrawable();
        this.mBackground = gradientDrawable;
        gradientDrawable.setColor(getQuickOptionColorUtils().getForegroundColor());
        setBackground(gradientDrawable);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getActionMasked()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
            k.l(velocityTrackerObtain, "obtain()");
            this.velocityTracker = velocityTrackerObtain;
            velocityTrackerObtain.addMovement(motionEvent);
            this.swipeStartPoint = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
        } else if (numValueOf != null && numValueOf.intValue() == 2) {
            PointF pointF = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
            this.swipeEndPoint = pointF;
            if (Math.abs(pointF.x - this.swipeStartPoint.x) > 5.0f) {
                this.isClick = false;
                updateSwipeTranslation(motionEvent);
                this.velocityTracker.addMovement(motionEvent);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 1) {
            if (this.isClick) {
                NotificationManager notificationManager = getNotificationManager();
                Context context = getContext();
                k.l(context, "context");
                notificationManager.executeNotification(context, getNotification());
            } else {
                onSwipeEnd();
                resetFactor();
            }
        }
        return true;
    }

    public final void setNotificationManager(NotificationManager notificationManager) {
        k.m(notificationManager, "<set-?>");
        this.notificationManager = notificationManager;
    }

    public final void setQuickOptionColorUtils(QuickOptionColorUtils quickOptionColorUtils) {
        k.m(quickOptionColorUtils, "<set-?>");
        this.quickOptionColorUtils = quickOptionColorUtils;
    }

    public final void setSaLogging(SALogging sALogging) {
        k.m(sALogging, "<set-?>");
        this.saLogging = sALogging;
    }

    public final void updateViews(int i6, int i10, int i11, int i12, int i13) {
        ViewGroup.LayoutParams layoutParams = getIconView().getLayoutParams();
        k.l(layoutParams, "iconView.layoutParams");
        layoutParams.width = i6;
        layoutParams.height = i6;
        getTitle().getLayoutParams().height = i10;
        getTitle().setTextSize(0, i12);
        getContent().getLayoutParams().height = i11;
        getContent().setTextSize(0, i13);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NotificationView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.tag = "NotificationView";
        this.binding$delegate = k.G(new NotificationView$binding$2(this));
        this.notification$delegate = k.G(new NotificationView$notification$2(this));
        this.title$delegate = k.G(new NotificationView$title$2(this));
        this.content$delegate = k.G(new NotificationView$content$2(this));
        this.iconView$delegate = k.G(new NotificationView$iconView$2(this));
        this.isClick = true;
        this.maxFlingVelocity = ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
        this.releaseVelocity = getResources().getDimensionPixelSize(R.dimen.notification_fling_release_velocity);
        VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
        k.l(velocityTrackerObtain, "obtain()");
        this.velocityTracker = velocityTrackerObtain;
        this.swipeStartPoint = new PointF(0.0f, 0.0f);
        this.swipeEndPoint = new PointF(0.0f, 0.0f);
    }
}
