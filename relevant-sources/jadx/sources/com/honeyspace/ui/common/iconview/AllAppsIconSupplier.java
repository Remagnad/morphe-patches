package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.graphics.drawable.Drawable;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.ui.common.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class AllAppsIconSupplier implements IconSupplier, LogTag {
    private final Context context;
    private Drawable defaultThemeAllAppsIcon;
    private Drawable icon;
    private Drawable openThemeAllAppsIcon;
    private final mm.d openThemeDataSource$delegate;
    private final String tag;

    public AllAppsIconSupplier(Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "AllAppsIconSupplier";
        this.openThemeDataSource$delegate = k.G(new AllAppsIconSupplier$openThemeDataSource$2(this));
        this.defaultThemeAllAppsIcon = getDefaultIcon();
        this.openThemeAllAppsIcon = getThemeIcon();
        this.icon = createIcon();
    }

    private final Drawable createIcon() {
        return getOpenThemeDataSource().isDefaultIconTheme() ? this.defaultThemeAllAppsIcon : this.openThemeAllAppsIcon;
    }

    private final Drawable getDefaultIcon() {
        Drawable drawableSemGetDrawableForIconTray = this.context.getPackageManager().semGetDrawableForIconTray(this.context.getResources().getDrawable(R.drawable.adaptive_ic_allapps, null), 48);
        k.l(drawableSemGetDrawableForIconTray, "context.packageManager.s…CON_MASK_COLORTHEME\n    )");
        return drawableSemGetDrawableForIconTray;
    }

    private final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.openThemeDataSource$delegate.getValue();
    }

    private final Drawable getThemeIcon() {
        if (getOpenThemeDataSource().isDefaultIconTheme()) {
            return this.defaultThemeAllAppsIcon;
        }
        Drawable drawableLoadDrawable = getOpenThemeDataSource().loadDrawable(ThemeItem.IC_ALLAPPS);
        return drawableLoadDrawable == null ? getDefaultIcon() : drawableLoadDrawable;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void clear() {
        IconSupplier.DefaultImpls.clear(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon(IconItem iconItem) {
        IconSupplier.DefaultImpls.updateIcon(this, iconItem);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIconSize(int i6) {
        IconSupplier.DefaultImpls.updateIconSize(this, i6);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier, x0.h
    public Drawable get() {
        return this.icon;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon() {
        this.defaultThemeAllAppsIcon = getDefaultIcon();
        this.openThemeAllAppsIcon = getThemeIcon();
        this.icon = createIcon();
    }
}
