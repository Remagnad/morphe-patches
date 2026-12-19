package cd;

import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f4532a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public View f4533b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4534c;

    public e(int i6, View view, f fVar) {
        k.m(fVar, ParserConstants.TAG_ITEM);
        this.f4532a = fVar;
        this.f4533b = view;
        this.f4534c = i6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return k.d(this.f4532a, eVar.f4532a) && k.d(this.f4533b, eVar.f4533b) && this.f4534c == eVar.f4534c;
    }

    public final int hashCode() {
        int iHashCode = this.f4532a.hashCode() * 31;
        View view = this.f4533b;
        return Integer.hashCode(this.f4534c) + ((iHashCode + (view == null ? 0 : view.hashCode())) * 31);
    }

    public final String toString() {
        View view = this.f4533b;
        StringBuilder sb2 = new StringBuilder("StackedWidgetChildContent(item=");
        sb2.append(this.f4532a);
        sb2.append(", widgetView=");
        sb2.append(view);
        sb2.append(", type=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f4534c, ")");
    }
}
