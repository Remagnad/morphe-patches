package com.honeyspace.ui.common.iconview;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class AppShortcutBadge$icon$2 extends k implements um.a {
    final /* synthetic */ AppShortcutBadge this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppShortcutBadge$icon$2(AppShortcutBadge appShortcutBadge) {
        super(0);
        this.this$0 = appShortcutBadge;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final BitmapDrawable mo181invoke() {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(this.this$0.iconSize, this.this$0.iconSize, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Drawable drawable = this.this$0.baseIcon;
        if (drawable != null) {
            drawable.setBounds(0, 0, this.this$0.iconSize, this.this$0.iconSize);
        }
        Drawable drawable2 = this.this$0.baseIcon;
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        this.this$0.drawSmallIcon(canvas);
        return new BitmapDrawable(this.this$0.context.getResources(), bitmapCreateBitmap);
    }
}
