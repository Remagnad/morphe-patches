package gn;

import gi.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends g {
    public c(int i6) {
        super(android.support.v4.media.e.l("An unknown field for index ", i6));
    }

    public c(String str, ArrayList arrayList) {
        StringBuilder sb2;
        String str2;
        k.m(str, "serialName");
        if (arrayList.size() == 1) {
            sb2 = new StringBuilder("Field '");
            sb2.append((String) arrayList.get(0));
            sb2.append("' is required for type with serial name '");
            sb2.append(str);
            str2 = "', but it was missing";
        } else {
            sb2 = new StringBuilder("Fields ");
            sb2.append(arrayList);
            sb2.append(" are required for type with serial name '");
            sb2.append(str);
            str2 = "', but they were missing";
        }
        sb2.append(str2);
        super(sb2.toString(), 0);
    }
}
