package com.android.systemui.shared.rotation;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.util.AttributeSet;
import android.widget.ImageView;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.honeyspace.transition.data.AppTransitionParams;

/* JADX INFO: loaded from: classes.dex */
public class FloatingRotationButtonView extends ImageView {
    private static final float BACKGROUND_ALPHA = 0.92f;
    private final Configuration mLastConfiguration;
    private final Paint mOvalBgPaint;
    private KeyButtonRipple mRipple;

    public FloatingRotationButtonView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        KeyButtonRipple keyButtonRipple;
        int iUpdateFrom = this.mLastConfiguration.updateFrom(configuration);
        if (((iUpdateFrom & 1024) == 0 && (iUpdateFrom & AppTransitionParams.TransitionParams.FLAG_SCALE) == 0) || (keyButtonRipple = this.mRipple) == null) {
            return;
        }
        keyButtonRipple.updateResources();
    }

    @Override // android.view.View
    public void onWindowVisibilityChanged(int i6) {
        super.onWindowVisibilityChanged(i6);
        if (i6 != 0) {
            jumpDrawablesToCurrentState();
        }
    }

    public void setColors(int i6, int i10) {
        if (getDrawable() == null) {
            return;
        }
        getDrawable().setColorFilter(new PorterDuffColorFilter(i6, PorterDuff.Mode.SRC_IN));
        this.mOvalBgPaint.setColor(Color.valueOf(Color.red(i10), Color.green(i10), Color.blue(i10), 0.92f).toArgb());
        this.mRipple.setType(KeyButtonRipple.Type.OVAL);
    }

    public void setDarkIntensity(float f10) {
        this.mRipple.setDarkIntensity(f10);
    }

    public void setRipple(int i6) {
        KeyButtonRipple keyButtonRipple = new KeyButtonRipple(getContext(), this, i6);
        this.mRipple = keyButtonRipple;
        setBackground(keyButtonRipple);
    }

    public FloatingRotationButtonView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.mOvalBgPaint = new Paint(3);
        this.mLastConfiguration = getResources().getConfiguration();
        setClickable(true);
        setWillNotDraw(false);
        forceHasOverlappingRendering(false);
    }
}
