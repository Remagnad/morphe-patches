package com.honeyspace.ui.common.minusonepage;

import android.content.ComponentName;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes2.dex */
public final class ResourceData {
    private String appName;
    private final String appPrevResFilePath;
    private int appPrevResId;
    private final ComponentName componentName;
    private boolean embeddedPreview;

    public ResourceData(ComponentName componentName, String str, String str2, int i6, boolean z2) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str, "appName");
        k.m(str2, "appPrevResFilePath");
        this.componentName = componentName;
        this.appName = str;
        this.appPrevResFilePath = str2;
        this.appPrevResId = i6;
        this.embeddedPreview = z2;
    }

    public static /* synthetic */ ResourceData copy$default(ResourceData resourceData, ComponentName componentName, String str, String str2, int i6, boolean z2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            componentName = resourceData.componentName;
        }
        if ((i10 & 2) != 0) {
            str = resourceData.appName;
        }
        String str3 = str;
        if ((i10 & 4) != 0) {
            str2 = resourceData.appPrevResFilePath;
        }
        String str4 = str2;
        if ((i10 & 8) != 0) {
            i6 = resourceData.appPrevResId;
        }
        int i11 = i6;
        if ((i10 & 16) != 0) {
            z2 = resourceData.embeddedPreview;
        }
        return resourceData.copy(componentName, str3, str4, i11, z2);
    }

    public final ComponentName component1() {
        return this.componentName;
    }

    public final String component2() {
        return this.appName;
    }

    public final String component3() {
        return this.appPrevResFilePath;
    }

    public final int component4() {
        return this.appPrevResId;
    }

    public final boolean component5() {
        return this.embeddedPreview;
    }

    public final ResourceData copy(ComponentName componentName, String str, String str2, int i6, boolean z2) {
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        k.m(str, "appName");
        k.m(str2, "appPrevResFilePath");
        return new ResourceData(componentName, str, str2, i6, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ResourceData)) {
            return false;
        }
        ResourceData resourceData = (ResourceData) obj;
        return k.d(this.componentName, resourceData.componentName) && k.d(this.appName, resourceData.appName) && k.d(this.appPrevResFilePath, resourceData.appPrevResFilePath) && this.appPrevResId == resourceData.appPrevResId && this.embeddedPreview == resourceData.embeddedPreview;
    }

    public final String getAppName() {
        return this.appName;
    }

    public final String getAppPrevResFilePath() {
        return this.appPrevResFilePath;
    }

    public final int getAppPrevResId() {
        return this.appPrevResId;
    }

    public final ComponentName getComponentName() {
        return this.componentName;
    }

    public final boolean getEmbeddedPreview() {
        return this.embeddedPreview;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public int hashCode() {
        int iE = e.e(this.appPrevResId, e.f(this.appPrevResFilePath, e.f(this.appName, this.componentName.hashCode() * 31, 31), 31), 31);
        boolean z2 = this.embeddedPreview;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iE + r10;
    }

    public final void setAppName(String str) {
        k.m(str, "<set-?>");
        this.appName = str;
    }

    public final void setAppPrevResId(int i6) {
        this.appPrevResId = i6;
    }

    public final void setEmbeddedPreview(boolean z2) {
        this.embeddedPreview = z2;
    }

    public String toString() {
        return "ResourceData{" + this.componentName + ", " + this.appName + ", " + this.appPrevResId + ", " + this.embeddedPreview + "}";
    }
}
