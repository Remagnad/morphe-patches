package xd;

import android.animation.ArgbEvaluator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.android.systemui.shared.launcher.ArgbEvaluatorCompat;
import com.android.systemui.shared.rotation.RotationButton;
import com.android.systemui.shared.rotation.RotationButtonController;
import com.honeyspace.common.log.LogTag;
import com.sec.android.app.launcher.R;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements RotationButton, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f25510e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RotationButtonController f25511h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f25512i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FrameLayout f25513j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f25514k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f25515l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public AnimatedVectorDrawable f25516m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f25517n;

    public i(d dVar, Context context, RotationButtonController rotationButtonController, ImageView imageView, FrameLayout frameLayout, FrameLayout frameLayout2) {
        gi.k.m(dVar, "contextualLayout");
        gi.k.m(context, "context");
        gi.k.m(rotationButtonController, "rotationButtonController");
        gi.k.m(frameLayout, "contextualContainer");
        gi.k.m(frameLayout2, "remoteViewContainer");
        this.f25510e = dVar;
        this.f25511h = rotationButtonController;
        this.f25512i = imageView;
        this.f25513j = frameLayout;
        this.f25514k = frameLayout2;
        this.f25515l = "RotationContextButton";
        KeyButtonRipple keyButtonRipple = new KeyButtonRipple(context, imageView, R.dimen.key_button_ripple_max_width);
        keyButtonRipple.setType(KeyButtonRipple.Type.ROUNDED_RECT);
        imageView.setBackground(keyButtonRipple);
        imageView.setVisibility(8);
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final boolean acceptRotationProposal() {
        return this.f25512i.isAttachedToWindow();
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final View getCurrentView() {
        return this.f25512i;
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final Drawable getImageDrawable() {
        return this.f25516m;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25515l;
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final boolean hide() {
        boolean z2;
        Iterator it = k9.a.B(this.f25513j).iterator();
        while (true) {
            if (!it.hasNext()) {
                z2 = false;
                break;
            }
            if (((View) it.next()).getVisibility() == 0) {
                z2 = true;
                break;
            }
        }
        if (!z2) {
            this.f25514k.setVisibility(0);
        }
        this.f25517n = false;
        this.f25512i.setVisibility(8);
        this.f25510e.g();
        return true;
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final boolean isVisible() {
        return this.f25517n;
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final void setDarkIntensity(float f10) {
        ArgbEvaluator argbEvaluatorCompat = ArgbEvaluatorCompat.getInstance();
        RotationButtonController rotationButtonController = this.f25511h;
        Object objEvaluate = argbEvaluatorCompat.evaluate(f10, Integer.valueOf(rotationButtonController.getLightIconColor()), Integer.valueOf(rotationButtonController.getDarkIconColor()));
        gi.k.k(objEvaluate, "null cannot be cast to non-null type kotlin.Int");
        this.f25512i.setImageTintList(ColorStateList.valueOf(((Integer) objEvaluate).intValue()));
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final void setOnClickListener(View.OnClickListener onClickListener) {
        this.f25512i.setOnClickListener(onClickListener);
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final void setOnHoverListener(View.OnHoverListener onHoverListener) {
        this.f25512i.setOnHoverListener(onHoverListener);
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final void setRotationButtonController(RotationButtonController rotationButtonController) {
        ImageView imageView = this.f25512i;
        imageView.setContentDescription(imageView.getResources().getString(R.string.accessibility_rotate_button));
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final boolean show() {
        this.f25514k.setVisibility(4);
        this.f25512i.setVisibility(0);
        this.f25517n = true;
        this.f25510e.g();
        return true;
    }

    @Override // com.android.systemui.shared.rotation.RotationButton
    public final void updateIcon(int i6, int i10) {
        RotationButtonController rotationButtonController = this.f25511h;
        Drawable drawable = rotationButtonController.getContext().getDrawable(rotationButtonController.getIconResId());
        AnimatedVectorDrawable animatedVectorDrawable = drawable instanceof AnimatedVectorDrawable ? (AnimatedVectorDrawable) drawable : null;
        this.f25516m = animatedVectorDrawable;
        ImageView imageView = this.f25512i;
        imageView.setImageDrawable(animatedVectorDrawable);
        AnimatedVectorDrawable animatedVectorDrawable2 = this.f25516m;
        if (animatedVectorDrawable2 == null) {
            return;
        }
        animatedVectorDrawable2.setCallback(imageView);
    }
}
