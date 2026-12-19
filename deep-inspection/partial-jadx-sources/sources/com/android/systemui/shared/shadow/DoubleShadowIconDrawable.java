package com.android.systemui.shared.shadow;

import android.content.res.ColorStateList;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class DoubleShadowIconDrawable extends Drawable {
    private final int iconInsetSize;
    private final DoubleShadowTextHelper.ShadowInfo mAmbientShadowInfo;
    private final int mCanvasSize;
    private final RenderNode mDoubleShadowNode;
    private final InsetDrawable mIconDrawable;
    private final DoubleShadowTextHelper.ShadowInfo mKeyShadowInfo;

    public DoubleShadowIconDrawable(DoubleShadowTextHelper.ShadowInfo shadowInfo, DoubleShadowTextHelper.ShadowInfo shadowInfo2, Drawable drawable, int i6, int i10) {
        k.m(shadowInfo, "keyShadowInfo");
        k.m(shadowInfo2, "ambientShadowInfo");
        k.m(drawable, "iconDrawable");
        this.iconInsetSize = i10;
        int i11 = (i10 * 2) + i6;
        this.mCanvasSize = i11;
        this.mKeyShadowInfo = shadowInfo;
        this.mAmbientShadowInfo = shadowInfo2;
        setBounds(0, 0, i11, i11);
        InsetDrawable insetDrawable = new InsetDrawable(drawable, i10);
        this.mIconDrawable = insetDrawable;
        insetDrawable.setBounds(0, 0, i11, i11);
        this.mDoubleShadowNode = createShadowRenderNode();
    }

    private final RenderEffect createShadowRenderEffect(float f10, float f11, float f12, float f13) {
        RenderEffect renderEffectCreateColorFilterEffect = RenderEffect.createColorFilterEffect(new PorterDuffColorFilter(Color.argb(f13, 0.0f, 0.0f, 0.0f), PorterDuff.Mode.MULTIPLY), RenderEffect.createOffsetEffect(f11, f12, RenderEffect.createBlurEffect(f10, f10, Shader.TileMode.CLAMP)));
        k.l(renderEffectCreateColorFilterEffect, "createColorFilterEffect(…)\n            )\n        )");
        return renderEffectCreateColorFilterEffect;
    }

    private final RenderNode createShadowRenderNode() {
        RenderNode renderNode = new RenderNode("DoubleShadowNode");
        int i6 = this.mCanvasSize;
        renderNode.setPosition(0, 0, i6, i6);
        renderNode.setRenderEffect(RenderEffect.createBlendModeEffect(createShadowRenderEffect(this.mAmbientShadowInfo.getBlur(), this.mAmbientShadowInfo.getOffsetX(), this.mAmbientShadowInfo.getOffsetY(), this.mAmbientShadowInfo.getAlpha()), createShadowRenderEffect(this.mKeyShadowInfo.getBlur(), this.mKeyShadowInfo.getOffsetX(), this.mKeyShadowInfo.getOffsetY(), this.mKeyShadowInfo.getAlpha()), BlendMode.DST_ATOP));
        return renderNode;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        k.m(canvas, "canvas");
        if (canvas.isHardwareAccelerated()) {
            if (!this.mDoubleShadowNode.hasDisplayList()) {
                this.mIconDrawable.draw(this.mDoubleShadowNode.beginRecording());
                this.mDoubleShadowNode.endRecording();
            }
            canvas.drawRenderNode(this.mDoubleShadowNode);
        }
        this.mIconDrawable.draw(canvas);
    }

    public final int getIconInsetSize() {
        return this.iconInsetSize;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mCanvasSize;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mCanvasSize;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -2;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i6) {
        this.mIconDrawable.setAlpha(i6);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.mIconDrawable.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTint(int i6) {
        this.mIconDrawable.setTint(i6);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(ColorStateList colorStateList) {
        this.mIconDrawable.setTintList(colorStateList);
    }
}
