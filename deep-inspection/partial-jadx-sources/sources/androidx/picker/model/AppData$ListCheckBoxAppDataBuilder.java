package androidx.picker.model;

import android.graphics.drawable.Drawable;
import gi.k;
import n2.a;
import n2.c;
import n2.d;
import n2.e;

/* JADX INFO: loaded from: classes.dex */
@a(itemType = 2)
public final class AppData$ListCheckBoxAppDataBuilder {
    private Drawable actionIcon;
    private final c appInfo;
    private boolean dimmed;
    private String extraLabel;
    private Drawable icon;
    private String label;
    private boolean selected;
    private Drawable subIcon;
    private String subLabel;

    public AppData$ListCheckBoxAppDataBuilder(c cVar) {
        k.m(cVar, "appInfo");
        this.appInfo = cVar;
    }

    public final c getAppInfo() {
        return this.appInfo;
    }

    public final AppData$ListCheckBoxAppDataBuilder setActionIcon(Drawable drawable) {
        this.actionIcon = drawable;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setDimmed(boolean z2) {
        this.dimmed = z2;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setExtraLabel(String str) {
        this.extraLabel = str;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setIcon(Drawable drawable) {
        this.icon = drawable;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setLabel(String str) {
        this.label = str;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setSelected(boolean z2) {
        this.selected = z2;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setSubIcon(Drawable drawable) {
        this.subIcon = drawable;
        return this;
    }

    public final AppData$ListCheckBoxAppDataBuilder setSubLabel(String str) {
        this.subLabel = str;
        return this;
    }

    public d build() {
        return new e(this.appInfo, 2, this.icon, this.subIcon, this.label, this.subLabel, this.extraLabel, this.actionIcon, this.selected, this.dimmed, false, 1024);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$ListCheckBoxAppDataBuilder(d dVar) {
        this(dVar.f());
        k.m(dVar, "appInfoData");
        setIcon(dVar.getIcon());
        setSubIcon(dVar.k());
        setLabel(dVar.getLabel());
        setSubLabel(dVar.m());
        setExtraLabel(dVar.i());
        setActionIcon(dVar.e());
        setSelected(dVar.g());
        setDimmed(dVar.j());
    }
}
