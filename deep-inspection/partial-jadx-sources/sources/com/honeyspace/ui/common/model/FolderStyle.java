package com.honeyspace.ui.common.model;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Trace;
import android.support.v4.media.e;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.BitmapUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Iterator;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import mm.d;
import nm.j;
import nm.t;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class FolderStyle implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final int DEFAULT_COLOR_COUNT = 5;
    private static final long FOLDER_ICON_NIGHT_COLOR = 3427683929L;
    private static final int FOLDER_ICON_TYPE_COLOR = 0;
    private static final int FOLDER_ICON_TYPE_IMAGE = 1;
    public static final int INVALID_COLOR = 33554431;
    public static final int INVALID_VALUE = -1;
    private final BackgroundData[] backgroundData;
    private final Context context;
    private int folderShape;
    private final d globalSettingsDataSource$delegate;
    private int iconSize;
    private int iconType;
    private final d openThemeDataSource$delegate;
    private final String tag;

    public static final class BackgroundData {
        private Bitmap bitmap;
        private int color;

        public BackgroundData(int i6, Bitmap bitmap) {
            k.m(bitmap, "bitmap");
            this.color = i6;
            this.bitmap = bitmap;
        }

        public static /* synthetic */ BackgroundData copy$default(BackgroundData backgroundData, int i6, Bitmap bitmap, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = backgroundData.color;
            }
            if ((i10 & 2) != 0) {
                bitmap = backgroundData.bitmap;
            }
            return backgroundData.copy(i6, bitmap);
        }

        public final int component1() {
            return this.color;
        }

        public final Bitmap component2() {
            return this.bitmap;
        }

        public final BackgroundData copy(int i6, Bitmap bitmap) {
            k.m(bitmap, "bitmap");
            return new BackgroundData(i6, bitmap);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof BackgroundData)) {
                return false;
            }
            BackgroundData backgroundData = (BackgroundData) obj;
            return this.color == backgroundData.color && k.d(this.bitmap, backgroundData.bitmap);
        }

        public final Bitmap getBitmap() {
            return this.bitmap;
        }

        public final int getColor() {
            return this.color;
        }

        public int hashCode() {
            return this.bitmap.hashCode() + (Integer.hashCode(this.color) * 31);
        }

        public final void setBitmap(Bitmap bitmap) {
            k.m(bitmap, "<set-?>");
            this.bitmap = bitmap;
        }

        public final void setColor(int i6) {
            this.color = i6;
        }

        public String toString() {
            return "BackgroundData(color=" + this.color + ", bitmap=" + this.bitmap + ")";
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public enum IconColorId {
        DEFAULT_COLOR_WHITE(R.color.close_folder_color1),
        DEFAULT_COLOR_ORANE(R.color.close_folder_color4),
        DEFAULT_COLOR_YELLOW(R.color.close_folder_color5),
        DEFAULT_COLOR_GREEN(R.color.close_folder_color3),
        DEFAULT_COLOR_BLUE(R.color.close_folder_color2);


        /* JADX INFO: renamed from: id, reason: collision with root package name */
        private final int f6543id;

        IconColorId(int i6) {
            this.f6543id = i6;
        }

        public final int getId() {
            return this.f6543id;
        }
    }

    public enum IconShapeId {
        SHAPE_ROUND_RECT(R.mipmap.folder_round_rect),
        SHAPE_OCTAGON(R.drawable.folder_octagon),
        SHAPE_CIRCLE(R.drawable.folder_circle),
        SHAPE_PENTAGON(R.drawable.folder_pentagon),
        SHAPE_HEXAGON(R.drawable.folder_hexagon);


        /* JADX INFO: renamed from: id, reason: collision with root package name */
        private final int f6544id;

        IconShapeId(int i6) {
            this.f6544id = i6;
        }

        public final int getId() {
            return this.f6544id;
        }
    }

    @Inject
    public FolderStyle(@ApplicationContext Context context) {
        int iLoadInteger;
        k.m(context, "context");
        this.context = context;
        this.tag = "FolderStyle";
        this.openThemeDataSource$delegate = k.G(new FolderStyle$openThemeDataSource$2(this));
        this.globalSettingsDataSource$delegate = k.G(new FolderStyle$globalSettingsDataSource$2(this));
        if (getOpenThemeDataSource().isDefaultTheme() || (iLoadInteger = getOpenThemeDataSource().loadInteger(ThemeItem.CLOSE_FOLDER_SHAPE)) == -1) {
            iLoadInteger = IconShapeId.SHAPE_ROUND_RECT.ordinal();
        }
        this.folderShape = iLoadInteger;
        this.iconType = getOpenThemeDataSource().isDefaultTheme() ? 0 : getOpenThemeDataSource().loadInteger(ThemeItem.CLOSE_FOLDER_TYPE);
        this.iconSize = context.getResources().getDimensionPixelSize(R.dimen.app_icon_size);
        this.backgroundData = new BackgroundData[5];
        LogTagBuildersKt.info(this, e.n("init iconType:", this.iconType, "  folderShape:", this.folderShape, " "));
    }

    private final int getBackgroundColor(int i6, int i10) {
        int color = isDefaultTheme() ? this.context.getResources().getColor(IconColorId.values()[i6].getId(), null) : getOpenThemeDataSource().loadColor(ThemeItem.values()[i10]);
        return (isDefaultTheme() || color != 33554431) ? color : this.context.getResources().getColor(IconColorId.values()[i6].getId(), null);
    }

    public static /* synthetic */ Bitmap getColoredBg$default(FolderStyle folderStyle, Context context, int i6, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = folderStyle.getColor(0);
        }
        return folderStyle.getColoredBg(context, i6);
    }

    private final Bitmap getColoredBitmap(Resources resources, int i6) {
        return BitmapUtils.INSTANCE.createColoredBitmap(resources, IconShapeId.values()[this.folderShape].getId(), i6);
    }

    private final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        return (GlobalSettingsDataSource) this.globalSettingsDataSource$delegate.getValue();
    }

    private final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final boolean isWallpaperTheme() {
        Integer num = (Integer) getGlobalSettingsDataSource().get(GlobalSettingKeys.INSTANCE.getWALLPAPER_THEME_STATE()).getValue();
        return num != null && num.intValue() == 1;
    }

    public final int getColor(int i6) {
        if (isDefaultTheme() && isNightModeTheme() && i6 == 0) {
            return -867283367;
        }
        BackgroundData backgroundData = this.backgroundData[i6];
        return backgroundData != null ? backgroundData.getColor() : getBackgroundColor(i6, ThemeItem.CLOSE_FOLDER_COLOR_1.ordinal() + i6);
    }

    public final int getColorIndex(int i6) {
        if (isDefaultTheme() && isNightModeTheme() && i6 == -867283367) {
            return 0;
        }
        BackgroundData[] backgroundDataArr = this.backgroundData;
        int length = backgroundDataArr.length;
        for (int i10 = 0; i10 < length; i10++) {
            BackgroundData backgroundData = backgroundDataArr[i10];
            if (backgroundData != null && backgroundData.getColor() == i6) {
                return i10;
            }
        }
        return -1;
    }

    public final Bitmap getColoredBg(Context context, int i6) {
        Bitmap coloredBitmap;
        Bitmap bitmap;
        Drawable drawableLoadDrawable;
        k.m(context, "context");
        if (!getOpenThemeDataSource().isDefaultTheme() && this.iconType == 1 && (drawableLoadDrawable = getOpenThemeDataSource().loadDrawable(ThemeItem.HOMESCREEN_IC_FOLDER_DEFAULT)) != null) {
            Bitmap bitmapDrawableToBitmap = BitmapUtils.INSTANCE.drawableToBitmap(drawableLoadDrawable);
            int i10 = this.iconSize;
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmapDrawableToBitmap, i10, i10, true);
            k.l(bitmapCreateScaledBitmap, "createScaledBitmap(\n    …   true\n                )");
            return bitmapCreateScaledBitmap;
        }
        try {
            Trace.beginSection("createColoredBitmap");
            int colorIndex = getColorIndex(i6);
            if (colorIndex == -1) {
                Resources resources = context.getResources();
                k.l(resources, "context.resources");
                coloredBitmap = getColoredBitmap(resources, i6);
            } else {
                BackgroundData backgroundData = this.backgroundData[colorIndex];
                if (backgroundData == null || (bitmap = backgroundData.getBitmap()) == null) {
                    Resources resources2 = context.getResources();
                    k.l(resources2, "context.resources");
                    coloredBitmap = getColoredBitmap(resources2, i6);
                } else {
                    coloredBitmap = bitmap;
                }
            }
            return coloredBitmap;
        } finally {
            Trace.endSection();
        }
    }

    public final boolean getHasIconTitleBg() {
        return getOpenThemeDataSource().loadDrawable(ThemeItem.TITLE_BACKGROUND) != null;
    }

    public final int getIconSize() {
        return this.iconSize;
    }

    public final boolean getSupportColorButton() {
        int i6 = this.iconType;
        return i6 == 0 || i6 == -1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void initBackgroundData(Resources resources) {
        k.m(resources, "resources");
        int iOrdinal = ThemeItem.CLOSE_FOLDER_COLOR_1.ordinal();
        this.iconSize = ModelFeature.Companion.isTabletModel() ? this.context.getResources().getDimensionPixelSize(R.dimen.app_icon_size_tablet) : this.context.getResources().getDimensionPixelSize(R.dimen.app_icon_size);
        Iterator it = j.h1(this.backgroundData).iterator();
        while (it.hasNext()) {
            int iA = ((t) it).a();
            int i6 = iOrdinal + 1;
            int backgroundColor = getBackgroundColor(iA, iOrdinal);
            this.backgroundData[iA] = new BackgroundData(backgroundColor, getColoredBitmap(resources, backgroundColor));
            LogTagBuildersKt.info(this, "themeColor: " + backgroundColor + " " + isDefaultTheme());
            iOrdinal = i6;
        }
    }

    public final boolean isDefaultTheme() {
        return getOpenThemeDataSource().isDefaultTheme();
    }

    public final boolean isNightModeTheme() {
        return (this.context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    public final void setIconSize(int i6) {
        this.iconSize = i6;
    }

    public final boolean supportThemeColor() {
        return (!isDefaultTheme() && this.iconType == 0) || (isDefaultTheme() && isWallpaperTheme());
    }
}
