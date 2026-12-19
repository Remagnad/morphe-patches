package com.honeyspace.ui.common.tips;

import a7.g;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.ContextWrapper;
import android.provider.Settings;
import android.support.v4.media.e;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.picker.features.composable.widget.b;
import com.airbnb.lottie.LottieAnimationView;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.TaskbarUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import e2.a;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class TaskbarTips extends ContextWrapper implements LogTag {
    private final ImageView closeButton;
    private final TextView contents;
    private final Context context;
    private boolean isShowing;
    private final LottieAnimationView lottieAnimation;
    private final String tag;

    @Inject
    public TaskbarUtil taskbarUtil;
    private final View tips;
    private final RelativeLayout tipsContainer;
    private final TextView title;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public TaskbarTips(@ApplicationContext Context context) {
        super(context);
        k.m(context, "context");
        this.context = context;
        this.tag = "TaskbarTips";
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.taskbar_tips, (ViewGroup) null);
        k.l(viewInflate, "from(context)\n        .i…ayout.taskbar_tips, null)");
        this.tips = viewInflate;
        RelativeLayout relativeLayout = (RelativeLayout) viewInflate.findViewById(R.id.tips_container);
        this.tipsContainer = relativeLayout;
        this.lottieAnimation = (LottieAnimationView) viewInflate.findViewById(R.id.lottie);
        this.title = (TextView) viewInflate.findViewById(R.id.title);
        this.contents = (TextView) viewInflate.findViewById(R.id.contents);
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.close);
        this.closeButton = imageView;
        imageView.setContentDescription(context.getString(R.string.taskbar_close_tips));
        imageView.setOnClickListener(new a(16, this));
        relativeLayout.setOnTouchListener(new com.honeyspace.ui.common.a(3));
        ((RelativeLayout) viewInflate.findViewById(R.id.tips_layer)).setOnTouchListener(new b(4, this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _init_$lambda$0(TaskbarTips taskbarTips, View view) {
        k.m(taskbarTips, "this$0");
        taskbarTips.hide();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean _init_$lambda$1(View view, MotionEvent motionEvent) {
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void hide$lambda$4(TaskbarTips taskbarTips, ValueAnimator valueAnimator) {
        k.m(taskbarTips, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        taskbarTips.tipsContainer.setScaleX(fFloatValue);
        taskbarTips.tipsContainer.setScaleY(fFloatValue);
        taskbarTips.tipsContainer.setAlpha(fFloatValue);
    }

    private final void initView() {
        this.tipsContainer.setScaleX(1.0f);
        this.tipsContainer.setScaleY(1.0f);
        this.tipsContainer.setAlpha(1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean lambda$3$lambda$2(TaskbarTips taskbarTips, View view, MotionEvent motionEvent) {
        k.m(taskbarTips, "this$0");
        if (motionEvent.getAction() != 0) {
            return true;
        }
        taskbarTips.hide();
        return true;
    }

    private final void setWrapContentSize() {
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.taskbar_tips_lottie_margin_bottom) + getResources().getDimensionPixelSize(R.dimen.taskbar_tips_lottie_height) + (getResources().getDimensionPixelSize(R.dimen.taskbar_tips_padding_vertical) * 2);
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getResources().getDimensionPixelSize(R.dimen.taskbar_tips_width) - (getResources().getDimensionPixelSize(R.dimen.taskbar_tips_padding_horizontal) * 2), 1073741824);
        this.title.measure(iMakeMeasureSpec, 0);
        this.contents.measure(iMakeMeasureSpec, 0);
        this.tipsContainer.getLayoutParams().height = this.contents.getMeasuredHeight() + this.title.getMeasuredHeight() + dimensionPixelSize;
        int measuredHeight = this.title.getMeasuredHeight();
        int measuredHeight2 = this.contents.getMeasuredHeight();
        StringBuilder sbS = e.s("lottieHeight: ", dimensionPixelSize, ", title: ", measuredHeight, ", contents: ");
        sbS.append(measuredHeight2);
        LogTagBuildersKt.info(this, sbS.toString());
        this.tipsContainer.requestLayout();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final TaskbarUtil getTaskbarUtil() {
        TaskbarUtil taskbarUtil = this.taskbarUtil;
        if (taskbarUtil != null) {
            return taskbarUtil;
        }
        k.Z("taskbarUtil");
        throw null;
    }

    public final void hide() {
        if (this.isShowing) {
            this.isShowing = false;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
            valueAnimatorOfFloat.setDuration(150L);
            valueAnimatorOfFloat.setInterpolator(a5.a.f156a);
            valueAnimatorOfFloat.addUpdateListener(new g(6, this));
            valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.tips.TaskbarTips.hide.2
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animation");
                    super.onAnimationEnd(animator);
                    if (TaskbarTips.this.tips.getParent() != null) {
                        TaskbarTips taskbarTips = TaskbarTips.this;
                        ((WindowManager) taskbarTips.getSystemService(WindowManager.class)).removeViewImmediate(taskbarTips.tips);
                    }
                }
            });
            valueAnimatorOfFloat.start();
        }
    }

    public final TaskbarTips initResources() {
        this.tipsContainer.setBackground(this.context.getDrawable(R.drawable.taskbar_tips_background));
        this.title.setTextColor(this.context.getColor(R.color.taskbar_tips_title_color));
        this.contents.setTextColor(this.context.getColor(R.color.taskbar_tips_contents_color));
        this.closeButton.setBackground(this.context.getDrawable(R.drawable.ripple_bg_dialog_button));
        this.closeButton.setImageDrawable(this.context.getDrawable(R.drawable.cancel_close));
        return this;
    }

    public final boolean isShowing() {
        return this.isShowing;
    }

    public final TaskbarTips setAnimation(int i6) {
        this.lottieAnimation.setAnimation(i6);
        return this;
    }

    public final TaskbarTips setContents(String str) {
        k.m(str, "contents");
        this.contents.setText(str);
        return this;
    }

    public final void setShowing(boolean z2) {
        this.isShowing = z2;
    }

    public final void setTaskbarUtil(TaskbarUtil taskbarUtil) {
        k.m(taskbarUtil, "<set-?>");
        this.taskbarUtil = taskbarUtil;
    }

    public final TaskbarTips setTitle(String str) {
        k.m(str, "title");
        this.title.setText(str);
        return this;
    }

    public final void show() {
        if (getTaskbarUtil().isShopDemo(this.context)) {
            LogTagBuildersKt.info(this, "Tips does not appear on LDU.");
            return;
        }
        LogTagBuildersKt.info(this, "show called");
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(Settings.canDrawOverlays(this.context) ? 2038 : 2226, 0, -3);
        ViewExtensionKt.removeFromParent(this.tips);
        ((WindowManager) getSystemService(WindowManager.class)).addView(this.tips, layoutParams);
        initView();
        setWrapContentSize();
        this.isShowing = true;
    }
}
