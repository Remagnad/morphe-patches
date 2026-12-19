package kg;

import android.net.Uri;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends a {
    public c(String str) {
        super(lg.c.class, str);
    }

    @Override // kg.a
    public final String[] a() {
        return new String[]{WidgetSearchProvider.APP_ID, "widgetName", "widgetImgUrl", "widgetSize", "widgetCnt"};
    }

    @Override // kg.a
    public final String b() {
        return UniversalSwitchEvent.TYPE_WIDGET;
    }

    @Override // kg.a
    public final void c() {
    }

    @Override // kg.a
    public final Object[] d(lg.a aVar) {
        lg.c cVar = (lg.c) aVar;
        String[] strArr = new String[5];
        strArr[0] = cVar.f17094g;
        strArr[1] = cVar.f17095h;
        Uri uri = cVar.f17096i;
        strArr[2] = uri != null ? uri.toString() : null;
        strArr[3] = cVar.f17098k;
        strArr[4] = cVar.f17097j;
        return strArr;
    }
}
