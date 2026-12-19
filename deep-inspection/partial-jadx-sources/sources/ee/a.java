package ee;

import android.graphics.drawable.Drawable;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ComponentKey f9702a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Drawable f9703b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CharSequence f9704c;

    public a(ComponentKey componentKey, Drawable drawable, CharSequence charSequence) {
        k.m(componentKey, "componentKey");
        k.m(drawable, ParserConstants.ATTR_ICON);
        k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        this.f9702a = componentKey;
        this.f9703b = drawable;
        this.f9704c = charSequence;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return k.d(this.f9702a, aVar.f9702a) && k.d(this.f9703b, aVar.f9703b) && k.d(this.f9704c, aVar.f9704c);
    }

    public final int hashCode() {
        return this.f9704c.hashCode() + ((this.f9703b.hashCode() + (this.f9702a.hashCode() * 31)) * 31);
    }

    public final String toString() {
        return "IconLabelData(componentKey=" + this.f9702a + ", icon=" + this.f9703b + ", label=" + ((Object) this.f9704c) + ")";
    }
}
