package hb;

import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Trace;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.util.BitmapUtils;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f13175e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final db.a f13176h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyDataSource f13177i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ShortcutDataSource f13178j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f13179k;

    public x0(Context context, db.a aVar, HoneyDataSource honeyDataSource, ShortcutDataSource shortcutDataSource) {
        gi.k.m(context, "context");
        gi.k.m(aVar, "folderRepository");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        this.f13175e = context;
        this.f13176h = aVar;
        this.f13177i = honeyDataSource;
        this.f13178j = shortcutDataSource;
        this.f13179k = "Folder_ItemCreator";
    }

    public final cb.n a(BaseItem baseItem, int i6, boolean z2, boolean z3, boolean z9) {
        MutableLiveData<Drawable> icon;
        Drawable.ConstantState constantState;
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        int iE = z9 ? this.f13176h.e() : baseItem.getId();
        if (baseItem instanceof ShortcutItem) {
            ShortcutItem shortcutItem = (ShortcutItem) baseItem;
            return shortcutItem.isDeepShortcut() ? new cb.k(i6, shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : iE, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), z2) : new cb.m(i6, shortcutItem.copy((65534 & 1) != 0 ? shortcutItem.getId() : iE, (65534 & 2) != 0 ? shortcutItem.getIcon() : null, (65534 & 4) != 0 ? shortcutItem.getLabel() : null, (65534 & 8) != 0 ? shortcutItem.getContrastWord() : null, (65534 & 16) != 0 ? shortcutItem.getBadgeCount() : null, (65534 & 32) != 0 ? shortcutItem.getBadgeType() : null, (65534 & 64) != 0 ? shortcutItem.getStyle() : null, (65534 & 128) != 0 ? shortcutItem.getSupplier() : null, (65534 & 256) != 0 ? shortcutItem.getIconState() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? shortcutItem.getDrag() : null, (65534 & 1024) != 0 ? shortcutItem.getMultiSelectMode() : null, (65534 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? shortcutItem.getShowMinusButton() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? shortcutItem.getIconBySoftwareConfig() : null, (65534 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? shortcutItem._intent : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? shortcutItem.user : null, (65534 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? shortcutItem.bundle : null), z2);
        }
        if (baseItem instanceof PairAppsItem) {
            PairAppsItem pairAppsItem = (PairAppsItem) baseItem;
            return new cb.l(pairAppsItem.copy((16382 & 1) != 0 ? pairAppsItem.getId() : iE, (16382 & 2) != 0 ? pairAppsItem.getIcon() : null, (16382 & 4) != 0 ? pairAppsItem.getLabel() : null, (16382 & 8) != 0 ? pairAppsItem.getContrastWord() : null, (16382 & 16) != 0 ? pairAppsItem.getBadgeCount() : null, (16382 & 32) != 0 ? pairAppsItem.getBadgeType() : null, (16382 & 64) != 0 ? pairAppsItem.getStyle() : null, (16382 & 128) != 0 ? pairAppsItem.getSupplier() : null, (16382 & 256) != 0 ? pairAppsItem.getIconState() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? pairAppsItem.getDrag() : null, (16382 & 1024) != 0 ? pairAppsItem.getMultiSelectMode() : null, (16382 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? pairAppsItem.getShowMinusButton() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? pairAppsItem.getIconBySoftwareConfig() : null, (16382 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? pairAppsItem.data : null), i6, z2);
        }
        Drawable drawableNewDrawable = null;
        if (!(baseItem instanceof AppItem)) {
            LogTagBuildersKt.warn(this, "createOpenFolderItem invalid item : " + baseItem);
            return null;
        }
        if (z3) {
            Drawable value = ((AppItem) baseItem).getIcon().getValue();
            if (value != null && (constantState = value.getConstantState()) != null) {
                drawableNewDrawable = constantState.newDrawable();
            }
            icon = new MutableLiveData<>(drawableNewDrawable);
        } else {
            icon = ((AppItem) baseItem).getIcon();
        }
        AppItem appItemCopy$default = AppItem.copy$default((AppItem) baseItem, iE, icon, null, null, null, null, null, null, null, null, null, null, null, null, null, false, 0, 131068, null);
        Rune.Companion companion = Rune.Companion;
        if (!companion.getSUPPORT_FOLDER_ICON_CACHE() && appItemCopy$default.getIconBySoftwareConfig() == null) {
            Drawable value2 = appItemCopy$default.getIcon().getValue();
            IconState value3 = appItemCopy$default.getIconState().getValue();
            boolean z10 = false;
            if (!(value3 != null && value3.needToShowGrayIcon())) {
                IconState value4 = appItemCopy$default.getIconState().getValue();
                if (value4 != null && value4.needToShowRestoredIcon()) {
                    z10 = true;
                }
                if (z10) {
                    if (value2 != null) {
                        try {
                            value2.setColorFilter(BitmapUtils.INSTANCE.getDimFilter(this.f13175e));
                            if (!companion.getSUPPORT_FOLDER_ICON_CACHE()) {
                                appItemCopy$default.setIconBySoftwareConfig(k9.a.v0(value2, value2.getIntrinsicWidth(), value2.getIntrinsicHeight(), 4));
                            }
                        } catch (Exception e3) {
                            LogTagBuildersKt.warn(this, "createOpenFolderItem error : " + e3);
                        }
                    }
                } else if ((value2 instanceof BitmapDrawable) && ((BitmapDrawable) value2).getBitmap() != null) {
                    try {
                        Trace.beginSection("copy bitmap");
                        if (!companion.getSUPPORT_FOLDER_ICON_CACHE()) {
                            appItemCopy$default.setIconBySoftwareConfig(((BitmapDrawable) value2).getBitmap().copy(Bitmap.Config.ARGB_8888, true));
                        }
                    } finally {
                        Trace.endSection();
                    }
                }
            } else if (value2 != null) {
                try {
                    value2.setColorFilter(BitmapUtils.INSTANCE.getGrayFilter());
                    if (!companion.getSUPPORT_FOLDER_ICON_CACHE()) {
                        appItemCopy$default.setIconBySoftwareConfig(k9.a.v0(value2, value2.getIntrinsicWidth(), value2.getIntrinsicHeight(), 4));
                    }
                } catch (Exception e10) {
                    LogTagBuildersKt.warn(this, "createOpenFolderItem error : " + e10);
                }
            }
        }
        return new cb.j(i6, appItemCopy$default, z2);
    }

    public final ShortcutItem b(Drawable drawable, CharSequence charSequence, Intent intent, UserHandle userHandle) {
        String uri = intent.toUri(0);
        gi.k.l(uri, "shortcutIntent.toUri(0)");
        return new ShortcutItem(this.f13177i.getNewHoneyId(), new MutableLiveData(drawable), new MutableLiveData(charSequence), null, null, null, null, null, null, null, null, null, null, uri, userHandle, null, 40952, null);
    }

    public final ShortcutItem c(Intent intent, PendingItem pendingItem) {
        Drawable drawableSemGetBadgedIconForIconTray = null;
        LauncherApps.PinItemRequest pinItemRequest = intent != null ? (LauncherApps.PinItemRequest) intent.getParcelableExtra("android.content.pm.extra.PIN_ITEM_REQUEST", LauncherApps.PinItemRequest.class) : null;
        boolean z2 = pinItemRequest instanceof LauncherApps.PinItemRequest;
        Context context = this.f13175e;
        if (z2) {
            ShortcutInfo shortcutInfo = pinItemRequest.getShortcutInfo();
            if (shortcutInfo == null) {
                return null;
            }
            CharSequence shortLabel = shortcutInfo.getShortLabel();
            Intent intent2 = ShortcutKey.Companion.getIntent(shortcutInfo);
            UserHandle userHandle = shortcutInfo.getUserHandle();
            Drawable drawableSemGetDrawableForIconTray = context.getPackageManager().semGetDrawableForIconTray(((LauncherApps) context.getSystemService(LauncherApps.class)).getShortcutIconDrawable(shortcutInfo, IconBaseInfo.INSTANCE.getIconDensity()), 16);
            gi.k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…N_MASK_SQUIRCLE\n        )");
            this.f13178j.addShortcutInfo(shortcutInfo);
            pinItemRequest.accept();
            gi.k.l(intent2, "intent");
            gi.k.l(userHandle, "userHandle");
            return b(drawableSemGetDrawableForIconTray, shortLabel, intent2, userHandle);
        }
        if (pendingItem == null) {
            return null;
        }
        Intent intent3 = intent != null ? (Intent) intent.getParcelableExtra("android.intent.extra.shortcut.INTENT", Intent.class) : null;
        String stringExtra = intent != null ? intent.getStringExtra("android.intent.extra.shortcut.NAME") : null;
        if (intent3 == null || stringExtra == null) {
            return null;
        }
        Bitmap bitmap = (Bitmap) intent.getParcelableExtra("android.intent.extra.shortcut.ICON", Bitmap.class);
        if (bitmap != null) {
            drawableSemGetBadgedIconForIconTray = new BitmapDrawable(context.getResources(), bitmap);
        } else {
            LauncherActivityInfo activityInfo = pendingItem.getActivityInfo();
            if (activityInfo != null) {
                drawableSemGetBadgedIconForIconTray = activityInfo.semGetBadgedIconForIconTray(IconBaseInfo.INSTANCE.getIconDensity());
            }
        }
        return b(drawableSemGetBadgedIconForIconTray, stringExtra, intent3, pendingItem.getUser());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13179k;
    }
}
