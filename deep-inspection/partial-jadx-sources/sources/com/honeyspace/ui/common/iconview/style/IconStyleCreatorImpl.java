package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.IconStyleCreator;
import com.honeyspace.sdk.source.entity.IconStyle;
import dagger.Binds;
import dagger.Module;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
public final class IconStyleCreatorImpl implements IconStyleCreator, LogTag {
    private final Context context;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private final String tag;

    @Module
    public interface IconStyleCreatorImplModule {
        @Singleton
        @Binds
        IconStyleCreator bind(IconStyleCreatorImpl iconStyleCreatorImpl);
    }

    @Inject
    public IconStyleCreatorImpl(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "IconStyleImpl";
    }

    private final CoverSyncHelper getCoverSyncHelper() {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(getGeneratedComponentManager(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getCoverSyncHelper();
    }

    private final HoneySpaceInfo getHoneySpaceInfo() {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(getGeneratedComponentManager(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getHoneySpaceInfo();
    }

    private final AbsIconStyleFactory getIconStyleFactory() {
        if (getSpaceType() == HoneySpaceType.DEX_SPACE) {
            return new DexIconStyleFactory(this.context);
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE()) {
            return new TabletIconStyleFactory(this.context);
        }
        if (companion.getSUPPORT_FLIP_TYPE()) {
            return new FlipIconStyleFactory(this.context);
        }
        if (!companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return new PhoneIconStyleFactory(this.context);
        }
        if (getCoverSyncHelper().isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(this.context)) {
            return new FoldCoverMainSyncIconStyleFactory(this.context);
        }
        return ContextExtensionKt.isMainDisplay(this.context) ? new FoldMainIconStyleFactory(this.context) : new FoldFrontIconStyleFactory(this.context);
    }

    private final HoneySpaceType getSpaceType() {
        if (getHoneySpaceInfo().isDexSpace()) {
            return HoneySpaceType.DEX_SPACE;
        }
        if (getHoneySpaceInfo().isEasySpace()) {
            return HoneySpaceType.EASY_SPACE;
        }
        return getHoneySpaceInfo().isHomeOnlySpace() ? HoneySpaceType.HOME_ONLY_SPACE : HoneySpaceType.ONE_UI_HOME_SPACE;
    }

    public final Context getContext() {
        return this.context;
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getGeneratedComponentManager() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        k.Z("generatedComponentManager");
        throw null;
    }

    @Override // com.honeyspace.sdk.IconStyleCreator
    public IconStyle getHorizontalIconStyle(Point point) {
        k.m(point, "grid");
        return getIconStyleFactory().getHorizontalIconStyle(point, 0);
    }

    @Override // com.honeyspace.sdk.IconStyleCreator
    public IconStyle getIconStyle(Point point) {
        k.m(point, "grid");
        if (getSpaceType() == HoneySpaceType.DEX_SPACE) {
            return new DexIconStyleFactory(this.context).getIconStyle(point, 0);
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE()) {
            return new TabletIconStyleFactory(this.context).getIconStyle(point, 0);
        }
        if (companion.getSUPPORT_FLIP_TYPE()) {
            return new FlipIconStyleFactory(this.context).getIconStyle(point, 0);
        }
        if (!companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return new PhoneIconStyleFactory(this.context).getIconStyle(point, 0);
        }
        if (getCoverSyncHelper().isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(this.context)) {
            return new FoldCoverMainSyncIconStyleFactory(this.context).getIconStyle(point, 0);
        }
        return ContextExtensionKt.isMainDisplay(this.context) ? new FoldMainIconStyleFactory(this.context).getIconStyle(point, 0) : new FoldFrontIconStyleFactory(this.context).getIconStyle(point, 0);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.sdk.IconStyleCreator
    public IconStyle getVerticalIconStyle(Point point) {
        k.m(point, "grid");
        return getIconStyleFactory().getVerticalIconStyle(point, 0);
    }

    public final void setGeneratedComponentManager(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        k.m(honeyGeneratedComponentManager, "<set-?>");
        this.generatedComponentManager = honeyGeneratedComponentManager;
    }
}
