package eb;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.Rune;
import com.honeyspace.common.utils.BitmapExtensionKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.iconview.AppShortcutBadge;
import com.honeyspace.ui.common.iconview.AppShortcutBadgeCreator;
import com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import com.honeyspace.ui.common.util.BitmapUtils;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneySystemSource f9339a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ShortcutDataSource f9340b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final AppTimerDataSource f9341c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CoroutineScope f9342d;

    public d4(HoneySystemSource honeySystemSource, ShortcutDataSource shortcutDataSource, AppTimerDataSource appTimerDataSource, CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "honeyPotScope");
        this.f9339a = honeySystemSource;
        this.f9340b = shortcutDataSource;
        this.f9341c = appTimerDataSource;
        this.f9342d = coroutineScope;
    }

    public final void a(Context context, cb.n nVar, int i6) {
        Drawable value;
        Drawable value2;
        Bitmap iconBySoftwareConfig;
        Bitmap icon;
        gi.k.m(context, "context");
        gi.k.m(nVar, "folderItem");
        if (nVar instanceof cb.j) {
            LiveIconSupplier.Companion companion = LiveIconSupplier.Companion;
            um.c cVarIsAttachable = companion.isAttachable();
            AppItem appItem = ((cb.j) nVar).f4430e;
            if (((Boolean) cVarIsAttachable.invoke(appItem.getComponent())).booleanValue() && (icon = companion.getIcon(context, appItem.getComponent())) != null) {
                if (!Rune.Companion.getSUPPORT_FOLDER_ICON_CACHE()) {
                    appItem.setIconBySoftwareConfig(icon);
                }
                MutableLiveData<Drawable> icon2 = appItem.getIcon();
                Resources resources = context.getResources();
                gi.k.l(resources, "context.resources");
                icon2.setValue(new BitmapDrawable(resources, icon));
            }
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(context, appItem.getComponent());
            if (appShortcutBadgeCreate != null) {
                if (!Rune.Companion.getSUPPORT_FOLDER_ICON_CACHE() && (iconBySoftwareConfig = appItem.getIconBySoftwareConfig()) != null) {
                    appItem.setIconBySoftwareConfig(BitmapExtensionKt.copyWithConfig(k9.a.v0(appShortcutBadgeCreate.get(iconBySoftwareConfig, i6), 0, 0, 7), Bitmap.Config.ARGB_8888));
                }
                Drawable value3 = appItem.getIcon().getValue();
                if (value3 != null) {
                    appItem.getIcon().setValue(appShortcutBadgeCreate.get(value3, i6));
                }
            }
        } else {
            boolean z2 = nVar instanceof cb.l;
            HoneySystemSource honeySystemSource = this.f9339a;
            if (z2) {
                cb.l lVar = (cb.l) nVar;
                lVar.f4436e.getIcon().setValue(new PairAppsIconSupplier(context, lVar.f4436e, honeySystemSource.getIconSource(), i6, null, 16, null).get());
            } else if (nVar instanceof cb.k) {
                ShortcutKey.Companion companion2 = ShortcutKey.Companion;
                ShortcutItem shortcutItem = ((cb.k) nVar).f4433e;
                ShortcutKey shortcutKey = companion2.getShortcutKey(shortcutItem.getIntent(), shortcutItem.getUser());
                if (shortcutKey != null) {
                    DeepShortcutIconSupplier deepShortcutIconSupplier = new DeepShortcutIconSupplier(context, shortcutKey, i6, this.f9340b, this.f9339a, this.f9342d, shortcutItem.getIcon().getValue(), null, 128, null);
                    DeepShortcutIconSupplier.updateIcon$default(deepShortcutIconSupplier, true, null, 2, null);
                    shortcutItem.getIcon().setValue(deepShortcutIconSupplier.get());
                    shortcutItem.updateIconState(this.f9340b, honeySystemSource, this.f9341c);
                }
            }
        }
        IconItem iconItemD = nVar.d();
        Rune.Companion companion3 = Rune.Companion;
        if (!companion3.getSUPPORT_FOLDER_ICON_CACHE()) {
            IconState value4 = iconItemD.getIconState().getValue();
            if ((value4 != null && value4.needToShowGrayIcon()) && (value2 = iconItemD.getIcon().getValue()) != null) {
                iconItemD.setIconBySoftwareConfig(BitmapUtils.convertToGrayBitmap$default(BitmapUtils.INSTANCE, value2, 0, 0, 6, null));
            }
        }
        if (companion3.getSUPPORT_FOLDER_ICON_CACHE()) {
            return;
        }
        IconState value5 = iconItemD.getIconState().getValue();
        if (!(value5 != null && value5.needToShowRestoredIcon()) || (value = iconItemD.getIcon().getValue()) == null) {
            return;
        }
        iconItemD.setIconBySoftwareConfig(BitmapUtils.convertToDimBitmap$default(BitmapUtils.INSTANCE, context, value, 0, 0, 12, null));
    }
}
