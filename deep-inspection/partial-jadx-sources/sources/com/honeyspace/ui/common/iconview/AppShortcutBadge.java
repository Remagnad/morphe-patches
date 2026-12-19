package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.BitmapExtensionKt;
import com.honeyspace.ui.common.R;
import gi.k;
import kotlin.jvm.internal.f;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class AppShortcutBadge implements h, LogTag {
    private static final float BADGE_ICON_SCALE = 0.444f;
    public static final Companion Companion = new Companion(null);
    private static final float SMALL_BADGE_ICON_SCALE = 0.33f;
    private final BadgeType badgeType;
    private Drawable baseIcon;
    private final Context context;
    private final mm.d icon$delegate;
    private int iconSize;
    private final String tag;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class BadgeType {
        public static final BadgeType DENY_LIST_APP = new DENY_LIST_APP("DENY_LIST_APP", 0);
        public static final BadgeType WORK_APP = new WORK_APP("WORK_APP", 1);
        public static final BadgeType INSTANT_APP = new INSTANT_APP("INSTANT_APP", 2);
        public static final BadgeType SECURE_FOLDER = new SECURE_FOLDER("SECURE_FOLDER", 3);
        public static final BadgeType CHINA_REMOVABLE = new CHINA_REMOVABLE("CHINA_REMOVABLE", 4);
        private static final /* synthetic */ BadgeType[] $VALUES = $values();

        public static final class CHINA_REMOVABLE extends BadgeType {
            public CHINA_REMOVABLE(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public Drawable getBadgeIcon(Context context) {
                k.m(context, "context");
                Drawable drawable = context.getResources().getDrawable(R.drawable.ic_china_shortcut_badge, null);
                k.l(drawable, "context.resources.getDra…ina_shortcut_badge, null)");
                return drawable;
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public float getBadgeScale() {
                return AppShortcutBadge.SMALL_BADGE_ICON_SCALE;
            }
        }

        public static final class DENY_LIST_APP extends BadgeType {
            public DENY_LIST_APP(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public Drawable getBadgeIcon(Context context) {
                k.m(context, "context");
                Drawable drawable = context.getResources().getDrawable(R.drawable.ic_unrestored, null);
                k.l(drawable, "context.resources.getDra…able.ic_unrestored, null)");
                return drawable;
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public float getBadgeScale() {
                return AppShortcutBadge.SMALL_BADGE_ICON_SCALE;
            }
        }

        public static final class INSTANT_APP extends BadgeType {
            public INSTANT_APP(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public Drawable getBadgeIcon(Context context) {
                k.m(context, "context");
                Drawable drawable = context.getResources().getDrawable(R.drawable.ic_instant_app_badge, null);
                k.l(drawable, "context.resources.getDra…_instant_app_badge, null)");
                return drawable;
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public float getBadgeScale() {
                return AppShortcutBadge.SMALL_BADGE_ICON_SCALE;
            }
        }

        public static final class SECURE_FOLDER extends BadgeType {
            public SECURE_FOLDER(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public Drawable getBadgeIcon(Context context) {
                k.m(context, "context");
                Drawable drawable = context.getResources().getDrawable(R.drawable.ic_secure_folder_app_badge, null);
                k.l(drawable, "context.resources.getDra…e_folder_app_badge, null)");
                return drawable;
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public float getBadgeScale() {
                return AppShortcutBadge.BADGE_ICON_SCALE;
            }
        }

        public static final class WORK_APP extends BadgeType {
            public WORK_APP(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public Drawable getBadgeIcon(Context context) {
                k.m(context, "context");
                Drawable drawable = context.getResources().getDrawable(R.drawable.ic_work_app_badge, null);
                k.l(drawable, "context.resources.getDra….ic_work_app_badge, null)");
                return drawable;
            }

            @Override // com.honeyspace.ui.common.iconview.AppShortcutBadge.BadgeType
            public float getBadgeScale() {
                return AppShortcutBadge.BADGE_ICON_SCALE;
            }
        }

        private static final /* synthetic */ BadgeType[] $values() {
            return new BadgeType[]{DENY_LIST_APP, WORK_APP, INSTANT_APP, SECURE_FOLDER, CHINA_REMOVABLE};
        }

        public /* synthetic */ BadgeType(String str, int i6, f fVar) {
            this(str, i6);
        }

        public static BadgeType valueOf(String str) {
            return (BadgeType) Enum.valueOf(BadgeType.class, str);
        }

        public static BadgeType[] values() {
            return (BadgeType[]) $VALUES.clone();
        }

        public abstract Drawable getBadgeIcon(Context context);

        public abstract float getBadgeScale();

        private BadgeType(String str, int i6) {
            super(str, i6);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public AppShortcutBadge(Context context, BadgeType badgeType) {
        k.m(context, "context");
        k.m(badgeType, "badgeType");
        this.context = context;
        this.badgeType = badgeType;
        this.tag = "BadgeIconDecorator";
        this.icon$delegate = k.G(new AppShortcutBadge$icon$2(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void drawSmallIcon(Canvas canvas) {
        Drawable badgeIcon = this.badgeType.getBadgeIcon(this.context);
        int badgeScale = (int) (this.badgeType.getBadgeScale() * this.iconSize);
        int i6 = this.iconSize;
        badgeIcon.setBounds(i6 - badgeScale, i6 - badgeScale, i6, i6);
        badgeIcon.draw(canvas);
    }

    private final Drawable getIcon() {
        return (Drawable) this.icon$delegate.getValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Drawable get(Drawable drawable, int i6) {
        k.m(drawable, "drawable");
        if (this.baseIcon != null) {
            return get();
        }
        if (i6 <= 0) {
            return drawable;
        }
        this.baseIcon = new BitmapDrawable(this.context.getResources(), BitmapExtensionKt.copyWithConfig(k9.a.v0(drawable, i6, i6, 4), Bitmap.Config.ARGB_8888));
        this.iconSize = i6;
        return get();
    }

    public final Drawable get(Bitmap bitmap, int i6) {
        k.m(bitmap, "bitmap");
        if (this.baseIcon != null) {
            return get();
        }
        BitmapDrawable bitmapDrawable = new BitmapDrawable(this.context.getResources(), bitmap);
        if (i6 <= 0) {
            return bitmapDrawable;
        }
        this.baseIcon = bitmapDrawable;
        this.iconSize = i6;
        return get();
    }

    @Override // x0.h
    public Drawable get() {
        return getIcon();
    }
}
