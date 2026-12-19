package androidx.picker.model;

import android.graphics.drawable.Drawable;
import gi.k;
import n2.a;
import n2.c;
import n2.d;
import n2.e;

/* JADX INFO: loaded from: classes.dex */
@a(itemType = 0)
public final class AppData$ListAppDataBuilder {
    private final c appInfo;
    private String extraLabel;
    private Drawable icon;
    private boolean isValueInSubLabel;
    private String label;
    private Drawable subIcon;
    private String subLabel;

    public AppData$ListAppDataBuilder(c cVar) {
        k.m(cVar, "appInfo");
        this.appInfo = cVar;
    }

    public static /* synthetic */ AppData$ListAppDataBuilder setSubLabel$default(AppData$ListAppDataBuilder appData$ListAppDataBuilder, String str, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        return appData$ListAppDataBuilder.setSubLabel(str, z2);
    }

    public final c getAppInfo() {
        return this.appInfo;
    }

    public final AppData$ListAppDataBuilder setExtraLabel(String str) {
        this.extraLabel = str;
        return this;
    }

    public final AppData$ListAppDataBuilder setIcon(Drawable drawable) {
        this.icon = drawable;
        return this;
    }

    public final AppData$ListAppDataBuilder setLabel(String str) {
        this.label = str;
        return this;
    }

    public final AppData$ListAppDataBuilder setSubIcon(Drawable drawable) {
        this.subIcon = drawable;
        return this;
    }

    public final AppData$ListAppDataBuilder setSubLabel(String str) {
        return setSubLabel$default(this, str, false, 2, null);
    }

    public d build() {
        return new e(this.appInfo, 0, this.icon, this.subIcon, this.label, this.subLabel, this.extraLabel, null, false, false, this.isValueInSubLabel, 896);
    }

    public final AppData$ListAppDataBuilder setSubLabel(String str, boolean z2) {
        this.subLabel = str;
        this.isValueInSubLabel = z2;
        return this;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$ListAppDataBuilder(d dVar) {
        this(dVar.f());
        k.m(dVar, "appInfoData");
        setIcon(dVar.getIcon());
        setSubIcon(dVar.k());
        setLabel(dVar.getLabel());
        setSubLabel(dVar.m(), dVar.h());
        setExtraLabel(dVar.i());
    }
}
