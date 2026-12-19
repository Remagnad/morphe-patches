package f9;

import android.content.Context;
import android.text.TextUtils;
import androidx.appcompat.widget.v4;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.ListIterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public abstract class c0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10457e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f10458h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10459i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f10460j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10461k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10462l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableSharedFlow f10463m;

    public c0(Context context) {
        gi.k.m(context, "context");
        this.f10457e = context;
        this.f10458h = "hot_words";
        this.f10459i = "local_hot_words";
        this.f10460j = "local_hot_words_timestamp";
        this.f10461k = "pref_default";
        this.f10462l = "refresh_hot_words";
        this.f10463m = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }

    public static String b(ArrayList arrayList) {
        if (arrayList.isEmpty()) {
            return "";
        }
        StringBuilder sb2 = new StringBuilder();
        int size = arrayList.size() - 1;
        for (int i6 = 0; i6 < size; i6++) {
            sb2.append(((z) arrayList.get(i6)).f10805a);
            sb2.append(",");
        }
        sb2.append(((z) arrayList.get(arrayList.size() - 1)).f10805a);
        String string = sb2.toString();
        gi.k.l(string, "sb.toString()");
        return string;
    }

    public final List a() {
        Context context = this.f10457e;
        String str = this.f10458h;
        String string = context.getSharedPreferences(str, 0).getString(this.f10459i, "");
        long jCurrentTimeMillis = System.currentTimeMillis() - context.getSharedPreferences(str, 0).getLong(this.f10460j, 0L);
        if (TextUtils.isEmpty(string) || jCurrentTimeMillis > 3600000) {
            try {
                nn.t tVar = new nn.t(new nn.s());
                URL url = new URL(((v0) this).f10754p);
                w8.h hVar = new w8.h();
                String string2 = url.toString();
                v4 v4Var = new v4();
                v4Var.e(null, string2);
                hVar.i(v4Var.a());
                hVar.g(HttpMethods.GET, null);
                nn.x.e(tVar, hVar.a(), false).b(new a0(this, context));
            } catch (MalformedURLException e3) {
                LogTagBuildersKt.info(this, "getOnlineHotWords MalformedURLException : " + e3.getMessage());
            }
        }
        boolean z2 = string == null || string.length() == 0;
        List listS0 = nm.o.f18313e;
        if (z2) {
            return listS0;
        }
        gi.k.m(string, "s");
        ArrayList arrayList = new ArrayList();
        List listA = new dn.f(",").a(string);
        if (!listA.isEmpty()) {
            ListIterator listIterator = listA.listIterator(listA.size());
            while (listIterator.hasPrevious()) {
                if (!(((String) listIterator.previous()).length() == 0)) {
                    listS0 = nm.m.S0(listA, listIterator.nextIndex() + 1);
                    break;
                }
            }
        }
        for (String str2 : (String[]) listS0.toArray(new String[0])) {
            if (!TextUtils.isEmpty(str2)) {
                gi.k.m(str2, "kwd");
                String str3 = String.format(((v0) this).f10753o, Arrays.copyOf(new Object[]{str2}, 1));
                gi.k.l(str3, "format(format, *args)");
                arrayList.add(new z(str2, str3));
            }
        }
        return arrayList;
    }

    public abstract ArrayList c(String str);

    public final void d(String str) {
        this.f10457e.getSharedPreferences(this.f10458h, 0).edit().putString(this.f10459i, str).apply();
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new b0(this, str, null), 3, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "HotwordManager";
    }
}
