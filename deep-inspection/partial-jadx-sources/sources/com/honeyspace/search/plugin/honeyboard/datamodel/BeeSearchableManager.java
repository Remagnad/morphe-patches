package com.honeyspace.search.plugin.honeyboard.datamodel;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.util.Base64;
import cn.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import en.d;
import en.e;
import f9.c1;
import f9.p1;
import f9.w0;
import f9.y0;
import f9.z0;
import gi.k;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlinx.coroutines.CoroutineScope;
import uh.a;

/* JADX INFO: loaded from: classes.dex */
public final class BeeSearchableManager extends p1 implements LogTag {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public BeeSearchableManager(Context context) {
        super(context, null, null, null);
        k.m(context, "context");
    }

    @Override // f9.p1
    public c1 getActiveSearchableFor(String str) {
        k.m(str, "informantKey");
        c1 c1Var = getCandidateSearchableList().get(str);
        if (c1Var == null || !c1Var.i(getValidChecker())) {
            return null;
        }
        return c1Var;
    }

    @Override // f9.p1
    public Map<String, c1> getCandidateSearchable() {
        LogTagBuildersKt.info(this, "getCandidateSearchable");
        long jA = d.a();
        w0 w0Var = new w0("com.samsung.android.app.contacts");
        w0Var.f10474k = "com.samsung.android.devicesearch.contacts";
        w0Var.f10476m = z0.f10808t;
        Intent intent = new Intent("android.intent.action.SEARCH");
        intent.setComponent(ComponentName.unflattenFromString("com.samsung.android.app.contacts/com.samsung.android.contacts.search.activity.ContactSearchActivity"));
        w0Var.f10477n = intent;
        w0Var.f10469f = new ComponentName("com.samsung.android.app.contacts", "com.samsung.android.contacts.contactslist.PeopleActivity");
        w0 w0Var2 = new w0("com.sec.android.gallery3d", 2);
        w0Var2.f10468e = "com.samsung.android.gallery.app.activity.external.GalleryExternalActivity";
        w0Var2.f10474k = "com.sec.android.gallery3d.provider.GallerySearchProvider";
        w0Var2.f10476m = y0.f10785t;
        w0Var2.f10469f = new ComponentName("com.sec.android.gallery3d", "com.samsung.android.gallery.app.activity.GalleryActivity");
        ArrayList arrayListQ = a.Q(w0Var, w0Var2);
        w0 w0Var3 = new w0("com.netflix.mediaclient", 1);
        byte[] bArrDecode = Base64.decode("Y29tLm5ldGZsaXgubWVkaWFjbGllbnQ=", 0);
        k.l(bArrDecode, "decode(encoded, Base64.DEFAULT)");
        Charset charset = dn.a.f9100a;
        w0Var3.f10467d = new String(bArrDecode, charset);
        w0Var3.f10469f = new ComponentName("com.netflix.mediaclient", "com.netflix.mediaclient.ui.launch.UIWebViewActivity");
        arrayListQ.add(w0Var3);
        w0 w0Var4 = new w0("com.iloen.melon/", 1);
        byte[] bArrDecode2 = Base64.decode("Y29tLmlsb2VuLm1lbG9u", 0);
        k.l(bArrDecode2, "decode(encoded, Base64.DEFAULT)");
        w0Var4.f10467d = new String(bArrDecode2, charset);
        w0Var4.f10469f = new ComponentName("com.iloen.melon", "com.iloen.melon.MusicBrowserActivity");
        arrayListQ.add(w0Var4);
        LogTagBuildersKt.info(this, "getCandidateSearchable: takes ".concat(en.a.f(e.a(jA))));
        LogTagBuildersKt.info(this, "result : " + arrayListQ.size());
        int iQ = zn.a.Q(n.u0(arrayListQ, 10));
        if (iQ < 16) {
            iQ = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iQ);
        for (Object obj : arrayListQ) {
            linkedHashMap.put(((c1) obj).f10464a, obj);
        }
        return linkedHashMap;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return "BeeSearchableManager";
    }

    @Override // f9.p1
    public void initCandidateSearchableList(CoroutineScope coroutineScope) {
        setCandidateSearchableList(getCandidateSearchable());
    }
}
