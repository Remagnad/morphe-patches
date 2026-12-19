package androidx.picker.model;

import android.graphics.drawable.Drawable;
import gi.k;
import n2.a;
import n2.c;
import n2.d;
import n2.e;

/* JADX INFO: loaded from: classes.dex */
@a(itemType = 4)
public final class AppData$ListRadioButtonAppDataBuilder {
    private Drawable actionIcon;
    private final c appInfo;
    private boolean dimmed;
    private Drawable icon;
    private String label;
    private boolean selected;
    private Drawable subIcon;
    private String subLabel;

    public AppData$ListRadioButtonAppDataBuilder(c cVar) {
        k.m(cVar, "appInfo");
        this.appInfo = cVar;
    }

    public final c getAppInfo() {
        return this.appInfo;
    }

    public final AppData$ListRadioButtonAppDataBuilder setActionIcon(Drawable drawable) {
        this.actionIcon = drawable;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setDimmed(boolean z2) {
        this.dimmed = z2;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setIcon(Drawable drawable) {
        this.icon = drawable;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setLabel(String str) {
        this.label = str;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setSelected(boolean z2) {
        this.selected = z2;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setSubIcon(Drawable drawable) {
        this.subIcon = drawable;
        return this;
    }

    public final AppData$ListRadioButtonAppDataBuilder setSubLabel(String str) {
        this.subLabel = str;
        return this;
    }

    public d build() {
        return new e(this.appInfo, 4, this.icon, this.subIcon, this.label, this.subLabel, null, this.actionIcon, this.selected, this.dimmed, false, 1088);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$ListRadioButtonAppDataBuilder(d dVar) {
        this(dVar.f());
        k.m(dVar, "appInfoData");
        setIcon(dVar.getIcon());
        setSubIcon(dVar.k());
        setLabel(dVar.getLabel());
        setSubLabel(dVar.m());
        setActionIcon(dVar.e());
        setSelected(dVar.g());
        setDimmed(dVar.j());
    }
}
