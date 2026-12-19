package od;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AppItem f18927a;

    public a(AppItem appItem) {
        k.m(appItem, ParserConstants.TAG_ITEM);
        this.f18927a = appItem;
    }

    public final boolean equals(Object obj) {
        return (obj instanceof a) && k.d(((a) obj).f18927a.getComponent(), this.f18927a.getComponent());
    }

    public final int hashCode() {
        AppItem appItem = this.f18927a;
        return appItem.getComponent().getUser().hashCode() + (appItem.getComponent().getComponentName().hashCode() * 31);
    }

    public final String toString() {
        return "SuggestedAppsItem(item=" + this.f18927a + ")";
    }
}
