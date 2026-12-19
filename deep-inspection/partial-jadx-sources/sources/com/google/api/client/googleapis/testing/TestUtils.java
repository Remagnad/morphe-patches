package com.google.api.client.googleapis.testing;

import java.io.IOException;
import java.net.URLDecoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import p7.g;
import p7.h;
import p7.i;
import p7.j;
import w6.f;

/* JADX INFO: loaded from: classes.dex */
public final class TestUtils {
    private static final String UTF_8 = "UTF-8";

    private TestUtils() {
    }

    public static Map<String, String> parseQuery(String str) throws IOException {
        ArrayList arrayList;
        HashMap map = new HashMap();
        j jVarA = j.a('&');
        str.getClass();
        f fVar = jVarA.f19744b;
        fVar.getClass();
        g gVar = new g(fVar, jVarA, str);
        while (gVar.hasNext()) {
            String str2 = (String) gVar.next();
            j jVarA2 = j.a('=');
            str2.getClass();
            Iterable hVar = new h(jVarA2, str2);
            if (hVar instanceof Collection) {
                arrayList = new ArrayList((Collection) hVar);
            } else {
                Iterator it = hVar.iterator();
                ArrayList arrayList2 = new ArrayList();
                while (true) {
                    i iVar = (i) it;
                    if (!iVar.hasNext()) {
                        break;
                    }
                    arrayList2.add(iVar.next());
                }
                arrayList = arrayList2;
            }
            if (arrayList.size() != 2) {
                throw new IOException("Invalid Query String");
            }
            map.put(URLDecoder.decode((String) arrayList.get(0), UTF_8), URLDecoder.decode((String) arrayList.get(1), UTF_8));
        }
        return map;
    }
}
