package androidx.picker.model;

import android.graphics.drawable.Drawable;
import gi.k;
import n2.a;
import n2.c;
import n2.d;
import n2.e;

/* JADX INFO: loaded from: classes.dex */
@a(itemType = 2)
public final class AppData$GridCheckBoxAppDataBuilder {
    private final c appInfo;
    private boolean dimmed;
    private Drawable icon;
    private String label;
    private boolean selected;
    private Drawable subIcon;
    private String subLabel;

    public AppData$GridCheckBoxAppDataBuilder(c cVar) {
        k.m(cVar, "appInfo");
        this.appInfo = cVar;
    }

    public final c getAppInfo() {
        return this.appInfo;
    }

    public final AppData$GridCheckBoxAppDataBuilder setDimmed(boolean z2) {
        this.dimmed = z2;
        return this;
    }

    public final AppData$GridCheckBoxAppDataBuilder setIcon(Drawable drawable) {
        this.icon = drawable;
        return this;
    }

    public final AppData$GridCheckBoxAppDataBuilder setLabel(String str) {
        this.label = str;
        return this;
    }

    public final AppData$GridCheckBoxAppDataBuilder setSelected(boolean z2) {
        this.selected = z2;
        return this;
    }

    public final AppData$GridCheckBoxAppDataBuilder setSubIcon(Drawable drawable) {
        this.subIcon = drawable;
        return this;
    }

    public final AppData$GridCheckBoxAppDataBuilder setSubLabel(String str) {
        this.subLabel = str;
        return this;
    }

    public d build() {
        return new e(this.appInfo, 2, this.icon, this.subIcon, this.label, this.subLabel, null, null, this.selected, this.dimmed, false, 1216);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$GridCheckBoxAppDataBuilder(d dVar) {
        this(dVar.f());
        k.m(dVar, "appInfoData");
        setIcon(dVar.getIcon());
        setSubIcon(dVar.k());
        setLabel(dVar.getLabel());
        setSubLabel(dVar.m());
        setSelected(dVar.g());
        setDimmed(dVar.j());
    }
}
