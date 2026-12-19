package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Trace;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.BitmapUtils;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderIconSupplier implements IconSupplier, LogTag {
    private static Bitmap BG_MASK = null;
    private static Bitmap BG_SHADOW = null;
    private static final int FOLDER_ICON_GRID = 3;
    private static final float GAP_RATIO = 0.04f;
    private static final float QUALITY_ICON_RATIO = 1.5f;
    private static final float SIZE_RATIO = 0.21f;
    private final Context context;
    private int drawGridX;
    private int drawIconCount;
    private boolean drawOnlyIcon;
    private Drawable icon;
    private Drawable iconWithBg;
    private final boolean isDefaultTheme;
    private boolean locked;
    private final String tag;
    public static final Companion Companion = new Companion(null);
    private static int iconGrid = 3;
    private static final Paint PAINTER = new Paint(3);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ Bitmap createBackgroundBitmap$default(Companion companion, Context context, int i6, Bitmap bitmap, boolean z2, int i10, boolean z3, int i11, Object obj) {
            if ((i11 & 16) != 0) {
                i10 = context.getResources().getColor(R.color.folder_icon_default_background_color, null);
            }
            int i12 = i10;
            if ((i11 & 32) != 0) {
                z3 = false;
            }
            return companion.createBackgroundBitmap(context, i6, bitmap, z2, i12, z3);
        }

        private final void drawShadow(Context context, int i6, int i10, Canvas canvas) {
            try {
                Trace.beginSection("decodeResource shadow");
                Bitmap bitmapCopy = getShadow(context).copy(Bitmap.Config.ARGB_8888, true);
                k.l(bitmapCopy, "getShadow(context).copy(…p.Config.ARGB_8888, true)");
                Trace.endSection();
                try {
                    Trace.beginSection("decodeResource mask");
                    Bitmap bgMask = getBgMask(context);
                    Trace.endSection();
                    Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bgMask, bitmapCopy.getWidth(), bitmapCopy.getHeight(), true);
                    Canvas canvas2 = new Canvas(bitmapCopy);
                    Paint paint = new Paint(3);
                    paint.setFilterBitmap(false);
                    paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
                    canvas2.drawBitmap(bitmapCreateScaledBitmap, 0.0f, 0.0f, paint);
                    paint.setColorFilter(new PorterDuffColorFilter(i6, PorterDuff.Mode.SRC_IN));
                    paint.setXfermode(null);
                    canvas2.drawBitmap(bitmapCreateScaledBitmap, 0.0f, 0.0f, paint);
                    float width = i10 / bitmapCopy.getWidth();
                    canvas.drawColor(0, PorterDuff.Mode.CLEAR);
                    int iSave = canvas.save();
                    canvas.scale(width, width);
                    canvas.drawBitmap(bitmapCopy, 0.0f, 0.0f, FolderIconSupplier.PAINTER);
                    canvas.restoreToCount(iSave);
                } catch (Throwable th2) {
                    Trace.endSection();
                    throw th2;
                }
            } catch (Throwable th3) {
                Trace.endSection();
                throw th3;
            }
        }

        private final Bitmap getBgMask(Context context) {
            Bitmap bitmap = FolderIconSupplier.BG_MASK;
            if (bitmap != null && bitmap.getDensity() == context.getResources().getDisplayMetrics().densityDpi) {
                return bitmap;
            }
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(context.getResources(), R.drawable.ic_bg_container_onedot_mask);
            FolderIconSupplier.BG_MASK = bitmapDecodeResource;
            k.l(bitmapDecodeResource, "decodeResource(\n        …G_MASK = it\n            }");
            return bitmapDecodeResource;
        }

        public static /* synthetic */ Point getChildPosition$default(Companion companion, int i6, int i10, boolean z2, boolean z3, int i11, Object obj) {
            if ((i11 & 8) != 0) {
                z3 = false;
            }
            return companion.getChildPosition(i6, i10, z2, z3);
        }

        private final float getGapRatio() {
            return (FolderIconSupplier.GAP_RATIO / getIconGrid()) * 3;
        }

        private final Bitmap getShadow(Context context) {
            Bitmap bitmap = FolderIconSupplier.BG_SHADOW;
            if (bitmap != null && bitmap.getDensity() == context.getResources().getDisplayMetrics().densityDpi) {
                return bitmap;
            }
            Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(context.getResources(), R.drawable.ic_bg_container_onedot);
            FolderIconSupplier.BG_SHADOW = bitmapDecodeResource;
            k.l(bitmapDecodeResource, "decodeResource(\n        …SHADOW = it\n            }");
            return bitmapDecodeResource;
        }

        public final Bitmap createBackgroundBitmap(Context context, int i6, Bitmap bitmap, boolean z2, int i10, boolean z3) {
            k.m(context, "context");
            k.m(bitmap, SALoggingUtils.SA_SOURCE);
            if (z3) {
                i6 = (int) (i6 * FolderIconSupplier.QUALITY_ICON_RATIO);
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i6, Bitmap.Config.ARGB_8888);
            bitmapCreateBitmap.setDensity(context.getResources().getConfiguration().densityDpi);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            if (!z2) {
                bitmap = Bitmap.createScaledBitmap(bitmap, i6, i6, true);
                bitmap.setDensity(bitmapCreateBitmap.getDensity());
            }
            canvas.drawBitmap(bitmap, 0.0f, 0.0f, FolderIconSupplier.PAINTER);
            if (z2 && Color.alpha(i10) != 0) {
                drawShadow(context, i10, i6, canvas);
            }
            return bitmapCreateBitmap;
        }

        public final Point getChildPosition(int i6, int i10, boolean z2, boolean z3) {
            Point point = new Point();
            if (z3) {
                i6 = (int) (i6 * FolderIconSupplier.QUALITY_ICON_RATIO);
            }
            Companion companion = FolderIconSupplier.Companion;
            int iconGrid = companion.getIconGrid();
            float f10 = i6;
            float gapRatio = companion.getGapRatio() * f10;
            float sizeRatio = companion.getSizeRatio() * f10;
            float f11 = ((f10 - ((iconGrid - 1) * gapRatio)) - (iconGrid * sizeRatio)) / 2;
            float f12 = gapRatio + sizeRatio;
            int i11 = (int) (((i10 % iconGrid) * f12) + f11);
            point.x = i11;
            point.y = (int) ((f12 * (i10 / iconGrid)) + f11);
            if (z2) {
                point.x = (i6 - ((int) sizeRatio)) - i11;
            }
            return point;
        }

        public final int getIconGrid() {
            return FolderIconSupplier.iconGrid;
        }

        public final int getMaxCountInPreview() {
            return getIconGrid() * getIconGrid();
        }

        public final float getSizeRatio() {
            return (FolderIconSupplier.SIZE_RATIO / getIconGrid()) * 3;
        }

        public final void setIconGrid(int i6) {
            FolderIconSupplier.iconGrid = i6;
        }
    }

    public FolderIconSupplier(Context context, boolean z2) {
        k.m(context, "context");
        this.context = context;
        this.isDefaultTheme = z2;
        this.tag = "FolderIconSupplier";
        this.drawGridX = 3;
    }

    private final Bitmap copyBitmap(Drawable drawable, int i6) {
        Bitmap bitmapCopy = k9.a.v0(drawable, i6, i6, 4).copy(Bitmap.Config.ARGB_8888, true);
        k.l(bitmapCopy, "toBitmap(\n        iconSi…p.Config.ARGB_8888, true)");
        return bitmapCopy;
    }

    private final Bitmap createChildIconBitmap(FolderIconInfo folderIconInfo, int i6) {
        Bitmap bitmapCopy;
        Object icon = folderIconInfo.getIcon();
        if (!(icon instanceof Bitmap)) {
            if (icon instanceof Drawable) {
                return drawableToBitmap((Drawable) folderIconInfo.getIcon(), i6, folderIconInfo.getNeedToShowGrayIcon(), folderIconInfo.getNeedToShowRestoredIcon());
            }
            return null;
        }
        if (((Bitmap) folderIconInfo.getIcon()).getConfig() == Bitmap.Config.HARDWARE) {
            LogTagBuildersKt.info(this, this.drawIconCount + "th bitmap is a Hardware Bitmap!");
            bitmapCopy = ((Bitmap) folderIconInfo.getIcon()).copy(Bitmap.Config.ARGB_8888, true);
        } else {
            bitmapCopy = (Bitmap) folderIconInfo.getIcon();
        }
        k.l(bitmapCopy, "bitmap");
        Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapCopy, i6, i6, true);
        k.l(bitmapCreateScaledBitmap, "createScaledBitmap(this, width, height, filter)");
        return bitmapCreateScaledBitmap;
    }

    private final void drawChildIcon(List<FolderIconInfo> list, Canvas canvas, int i6, int i10) {
        this.drawIconCount = 0;
        for (FolderIconInfo folderIconInfo : list) {
            Bitmap bitmapCreateChildIconBitmap = createChildIconBitmap(folderIconInfo, i10);
            if (bitmapCreateChildIconBitmap != null) {
                bitmapCreateChildIconBitmap.setDensity(canvas.getDensity());
                float sizeRatio = (i6 / i10) * Companion.getSizeRatio();
                int iSave = canvas.save();
                canvas.scale(sizeRatio, sizeRatio);
                canvas.drawBitmap(bitmapCreateChildIconBitmap, folderIconInfo.getPosition().x / sizeRatio, folderIconInfo.getPosition().y / sizeRatio, PAINTER);
                canvas.restoreToCount(iSave);
                this.drawIconCount++;
            }
        }
    }

    private final void drawLockIcon(Canvas canvas, int i6) {
        canvas.drawBitmap(Bitmap.createScaledBitmap(BitmapFactory.decodeResource(this.context.getResources(), R.drawable.sm_ic_home_foler_loc_kxx), i6, i6, true), 0.0f, 0.0f, PAINTER);
    }

    private final Bitmap drawableToBitmap(Drawable drawable, int i6, boolean z2, boolean z3) {
        if (!(drawable instanceof BitmapDrawable)) {
            if (drawable == null) {
                return null;
            }
            if (z2) {
                return BitmapUtils.INSTANCE.convertToGrayBitmap(drawable, i6, i6);
            }
            return z3 ? BitmapUtils.INSTANCE.convertToDimBitmap(this.context, drawable, i6, i6) : copyBitmap(drawable, i6);
        }
        if (((BitmapDrawable) drawable).getBitmap() == null) {
            LogTagBuildersKt.info(this, "drawableToBitmap bitmap is null");
            return null;
        }
        if (z2) {
            return BitmapUtils.INSTANCE.convertToGrayBitmap(drawable, i6, i6);
        }
        return z3 ? BitmapUtils.INSTANCE.convertToDimBitmap(this.context, drawable, i6, i6) : copyBitmap(drawable, i6);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void clear() {
        IconSupplier.DefaultImpls.clear(this);
    }

    public final Bitmap createBg(Bitmap bitmap, Context context, int i6, int i10) {
        k.m(bitmap, "bitmap");
        k.m(context, "context");
        try {
            Trace.beginSection("folder icon updateBg");
            return Companion.createBackgroundBitmap(context, i10, bitmap, this.isDefaultTheme, i6, true);
        } finally {
            Trace.endSection();
        }
    }

    public final Bitmap createIconBitmap(List<FolderIconInfo> list, int i6, int i10) {
        k.m(list, "drawableInfo");
        int i11 = (int) (i6 * QUALITY_ICON_RATIO);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i11, i11, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.setDensity(i10);
        if (this.locked) {
            drawLockIcon(canvas, i11);
            this.drawIconCount = list.size();
        } else {
            drawChildIcon(list, canvas, i11, i6);
        }
        k.l(bitmapCreateBitmap, "this");
        Resources resources = this.context.getResources();
        k.l(resources, "context.resources");
        this.icon = new BitmapDrawable(resources, bitmapCreateBitmap);
        this.drawGridX = iconGrid;
        return bitmapCreateBitmap;
    }

    public final int getDrawGridX() {
        return this.drawGridX;
    }

    public final int getDrawIconCount() {
        return this.drawIconCount;
    }

    public final boolean getDrawOnlyIcon() {
        return this.drawOnlyIcon;
    }

    public final Drawable getIcon() {
        return this.icon;
    }

    public final Drawable getIconWithBg() {
        return this.iconWithBg;
    }

    public final boolean getLocked() {
        return this.locked;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isDefaultTheme() {
        return this.isDefaultTheme;
    }

    public final void setDrawGridX(int i6) {
        this.drawGridX = i6;
    }

    public final void setDrawIconCount(int i6) {
        this.drawIconCount = i6;
    }

    public final void setDrawOnlyIcon(boolean z2) {
        this.drawOnlyIcon = z2;
    }

    public final void setIcon(Drawable drawable) {
        this.icon = drawable;
    }

    public final void setIconWithBg(Drawable drawable) {
        this.iconWithBg = drawable;
    }

    public final void setLocked(boolean z2) {
        this.locked = z2;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon() {
        IconSupplier.DefaultImpls.updateIcon(this);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIconSize(int i6) {
        IconSupplier.DefaultImpls.updateIconSize(this, i6);
    }

    public final void updateIconWithBg(Bitmap bitmap, List<FolderIconInfo> list, int i6) {
        k.m(bitmap, "bgBitmap");
        k.m(list, "folderIconInfo");
        Bitmap bitmapCopy = bitmap.copy(Bitmap.Config.ARGB_8888, true);
        Canvas canvas = new Canvas(bitmapCopy);
        canvas.setDensity(bitmapCopy.getDensity());
        canvas.drawBitmap(createIconBitmap(list, i6, bitmap.getDensity()), new Matrix(), null);
        Resources resources = this.context.getResources();
        k.l(resources, "context.resources");
        this.iconWithBg = new BitmapDrawable(resources, bitmapCopy);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier, x0.h
    public Drawable get() {
        Drawable drawable;
        return (!this.drawOnlyIcon || (drawable = this.icon) == null) ? this.iconWithBg : drawable;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon(IconItem iconItem) {
        IconSupplier.DefaultImpls.updateIcon(this, iconItem);
    }
}
