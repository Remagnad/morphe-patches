package com.honeyspace.core.repository;

import com.honeyspace.common.Rune;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class p implements DeviceStatusSource {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public DisplayType f6054a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public DisplayType f6055b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f6056c;

    @Inject
    public p() {
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        this.f6054a = companion.getDISPLAY_MAIN();
        this.f6055b = companion.getDISPLAY_MAIN();
        this.f6056c = -1;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final DisplayType getCurrentApplicationDisplay() {
        return this.f6055b;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final int getCurrentDensity() {
        return this.f6056c;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final DisplayType getCurrentDisplay() {
        return this.f6054a;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final DisplayType getCurrentDisplayType(boolean z2) {
        return DeviceStatusSource.DefaultImpls.getCurrentDisplayType(this, z2);
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final List getSupportDisplayList() {
        return Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() ? uh.a.P(DisplayType.MAIN, DisplayType.COVER) : uh.a.O(DisplayType.MAIN);
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final boolean isCoverState(boolean z2) {
        return DeviceStatusSource.DefaultImpls.isCoverState(this, z2);
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final boolean isMainState(boolean z2) {
        return DeviceStatusSource.DefaultImpls.isMainState(this, z2);
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final void setCurrentApplicationDisplay(DisplayType displayType) {
        gi.k.m(displayType, "<set-?>");
        this.f6055b = displayType;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final void setCurrentDensity(int i6) {
        this.f6056c = i6;
    }

    @Override // com.honeyspace.sdk.source.DeviceStatusSource
    public final void setCurrentDisplay(DisplayType displayType) {
        gi.k.m(displayType, "<set-?>");
        this.f6054a = displayType;
    }
}
