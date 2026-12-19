package com.honeyspace.common.di;

import android.support.v4.media.e;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.sdk.source.DefaultLayoutDataSource;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class HoneySpaceInfo {
    private DefaultLayoutDataSource dataParser;
    private boolean isFirstLoading;
    private final String name;

    public HoneySpaceInfo(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        this.name = str;
    }

    public static /* synthetic */ HoneySpaceInfo copy$default(HoneySpaceInfo honeySpaceInfo, String str, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = honeySpaceInfo.name;
        }
        return honeySpaceInfo.copy(str);
    }

    public final String component1() {
        return this.name;
    }

    public final HoneySpaceInfo copy(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        return new HoneySpaceInfo(str);
    }

    public boolean equals(Object obj) {
        k.k(obj, "null cannot be cast to non-null type com.honeyspace.common.di.HoneySpaceInfo");
        return k.d(this.name, ((HoneySpaceInfo) obj).name);
    }

    public final DefaultLayoutDataSource getDataParser() {
        return this.dataParser;
    }

    public final String getName() {
        return this.name;
    }

    public int hashCode() {
        return this.name.hashCode();
    }

    public final boolean isDexSpace() {
        return k.d(HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME, this.name);
    }

    public final boolean isEasySpace() {
        return k.d(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME, this.name);
    }

    public final boolean isFirstLoading() {
        return this.isFirstLoading;
    }

    public final boolean isHomeOnlySpace() {
        return k.d(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME, this.name);
    }

    public final boolean isOneUiSpace() {
        return k.d(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME, this.name);
    }

    public final void setDataParser(DefaultLayoutDataSource defaultLayoutDataSource) {
        this.dataParser = defaultLayoutDataSource;
    }

    public final void setFirstLoading(boolean z2) {
        this.isFirstLoading = z2;
    }

    public String toString() {
        return e.r("HoneySpaceInfo(name=", this.name, ")");
    }
}
