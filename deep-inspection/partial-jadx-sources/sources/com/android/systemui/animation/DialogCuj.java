package com.android.systemui.animation;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DialogCuj {
    private final int cujType;
    private final String tag;

    public DialogCuj(int i6, String str) {
        this.cujType = i6;
        this.tag = str;
    }

    public static /* synthetic */ DialogCuj copy$default(DialogCuj dialogCuj, int i6, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = dialogCuj.cujType;
        }
        if ((i10 & 2) != 0) {
            str = dialogCuj.tag;
        }
        return dialogCuj.copy(i6, str);
    }

    public final int component1() {
        return this.cujType;
    }

    public final String component2() {
        return this.tag;
    }

    public final DialogCuj copy(int i6, String str) {
        return new DialogCuj(i6, str);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof DialogCuj)) {
            return false;
        }
        DialogCuj dialogCuj = (DialogCuj) obj;
        return this.cujType == dialogCuj.cujType && k.d(this.tag, dialogCuj.tag);
    }

    public final int getCujType() {
        return this.cujType;
    }

    public final String getTag() {
        return this.tag;
    }

    public int hashCode() {
        int iHashCode = Integer.hashCode(this.cujType) * 31;
        String str = this.tag;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "DialogCuj(cujType=" + this.cujType + ", tag=" + this.tag + ")";
    }

    public /* synthetic */ DialogCuj(int i6, String str, int i10, f fVar) {
        this(i6, (i10 & 2) != 0 ? null : str);
    }
}
