package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import com.honeyspace.ui.common.R;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class IconView$checkBoxSelected$2 extends k implements um.a {
    final /* synthetic */ Context $context;
    final /* synthetic */ IconView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IconView$checkBoxSelected$2(IconView iconView, Context context) {
        super(0);
        this.this$0 = iconView;
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final IconView.DrawableProperty mo181invoke() {
        if (!this.this$0.getOpenThemeDataSource().isDefaultTheme()) {
            return new IconView.DrawableProperty(this.this$0.getResourceDrawable(R.drawable.check_selected_image), null, 0.0f, 0.0f, 10, null);
        }
        Drawable buttonBgDrawable = this.this$0.getButtonBgDrawable();
        if (buttonBgDrawable != null) {
            buttonBgDrawable.setTint(this.$context.getColor(R.color.check_selected_color));
        }
        return new IconView.DrawableProperty(new LayerDrawable(new Drawable[]{this.this$0.getButtonBgDrawable(), this.this$0.getButtonIconDrawable()}), null, 0.0f, 0.0f, 10, null);
    }
}
