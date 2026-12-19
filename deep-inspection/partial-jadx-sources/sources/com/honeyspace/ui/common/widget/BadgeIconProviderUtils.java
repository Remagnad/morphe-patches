package com.honeyspace.ui.common.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.util.ArrayMap;
import com.honeyspace.common.di.HoneySpaceScoped;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class BadgeIconProviderUtils {
    private final Context context;
    private final ArrayMap<UserHandle, Bitmap> userBadges;

    @Inject
    public BadgeIconProviderUtils(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.userBadges = new ArrayMap<>();
    }

    private final Bitmap getUserBadge(UserHandle userHandle, int i6) {
        synchronized (this.userBadges) {
            Bitmap bitmap = this.userBadges.get(userHandle);
            if (bitmap != null) {
                return bitmap;
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i6, Bitmap.Config.ARGB_8888);
            Drawable userBadgeDrawable = getUserBadgeDrawable(bitmapCreateBitmap, userHandle, i6);
            if (userBadgeDrawable instanceof BitmapDrawable) {
                bitmapCreateBitmap = ((BitmapDrawable) userBadgeDrawable).getBitmap();
            } else {
                bitmapCreateBitmap.eraseColor(0);
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                userBadgeDrawable.setBounds(0, 0, i6, i6);
                userBadgeDrawable.draw(canvas);
                canvas.setBitmap(null);
            }
            this.userBadges.put(userHandle, bitmapCreateBitmap);
            return bitmapCreateBitmap;
        }
    }

    private final Drawable getUserBadgeDrawable(Bitmap bitmap, UserHandle userHandle, int i6) {
        Drawable userBadgedDrawableForDensity = this.context.getPackageManager().getUserBadgedDrawableForDensity(new BitmapDrawable(this.context.getResources(), bitmap), userHandle, new Rect(0, 0, i6, i6), 0);
        k.l(userBadgedDrawableForDensity, "context.packageManager.g…dgeSize),\n        0\n    )");
        return userBadgedDrawableForDensity;
    }

    public final Drawable getBadgeForUser(UserHandle userHandle, int i6) {
        k.m(userHandle, "user");
        Bitmap userBadge = getUserBadge(userHandle, i6);
        BitmapDrawable bitmapDrawable = new BitmapDrawable(this.context.getResources(), userBadge);
        bitmapDrawable.setFilterBitmap(true);
        if (userBadge != null) {
            bitmapDrawable.setBounds(0, 0, userBadge.getWidth(), userBadge.getHeight());
        }
        return bitmapDrawable;
    }

    public final Context getContext() {
        return this.context;
    }
}
