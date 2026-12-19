package y1;

import android.graphics.drawable.Drawable;
import android.icu.text.AlphabeticIndex;
import android.os.Handler;
import android.os.LocaleList;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.lifecycle.LifecycleOwner;
import androidx.picker.controller.strategy.Strategy;
import androidx.picker.widget.q;
import cn.n;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import kotlinx.coroutines.flow.MutableStateFlow;
import n2.c;
import o9.e;
import o9.f;
import p2.h;
import vh.g;
import wh.b;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f25910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25911b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f25912c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f25913d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f25914e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f25915f;

    public a(Strategy strategy) {
        k.m(strategy, "strategy");
        ArrayList arrayList = new ArrayList();
        this.f25910a = arrayList;
        List listUnmodifiableList = Collections.unmodifiableList(arrayList);
        k.l(listUnmodifiableList, "unmodifiableList(dataList)");
        this.f25911b = listUnmodifiableList;
        this.f25912c = new ArrayList();
        this.f25914e = strategy;
        this.f25913d = new ArrayList();
    }

    public final void a(b bVar, rh.a aVar, e eVar) {
        if (eVar == null) {
            tm.a.R("CommandLiveHost", "callbackCommandUpdate: null callback");
            return;
        }
        boolean zC = c(aVar);
        f fVar = eVar.f18633b;
        MutableStateFlow mutableStateFlow = eVar.f18632a;
        if (zC) {
            mutableStateFlow.setValue(bVar);
            LogTagBuildersKt.info(fVar, "onCommandViewUpdated: " + (aVar != null ? aVar.f21767a : null) + " " + mutableStateFlow.getValue() + " " + (aVar != null ? Integer.valueOf(aVar.f21775i) : null));
            return;
        }
        mutableStateFlow.setValue(null);
        LogTagBuildersKt.info(fVar, "onCommandViewError: " + (aVar != null ? aVar.f21767a : null) + " " + mutableStateFlow.getValue() + " " + (aVar != null ? Integer.valueOf(aVar.f21775i) : null));
    }

    public final h b(c cVar) {
        k.m(cVar, "appInfo");
        List list = (List) this.f25910a;
        int iQ = zn.a.Q(n.u0(list, 10));
        if (iQ < 16) {
            iQ = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iQ);
        for (Object obj : list) {
            linkedHashMap.put(((h) obj).getKey(), obj);
        }
        return (h) linkedHashMap.get(cVar);
    }

    public final boolean c(rh.a aVar) {
        th.b bVar;
        if (aVar == null || (bVar = aVar.f21774h) == null) {
            return false;
        }
        int i6 = aVar.f21775i;
        if (i6 != 1 && i6 != 4) {
            return false;
        }
        int iA = bVar.a();
        if (iA == 2) {
            return true;
        }
        if (iA != 5) {
            return false;
        }
        return ((List) this.f25910a).contains(aVar.f21767a);
    }

    public final void d(String str) {
        vh.c cVar = (vh.c) ((Map) this.f25911b).get(str);
        if (cVar == null) {
            Log.w("[CmdV-1.1.8]CommandLiveHost", "refreshCommand: no data for " + str);
            return;
        }
        Object obj = cVar.f24563b;
        if (obj instanceof g) {
            vh.b bVar = (vh.b) ((g) obj);
            bVar.getClass();
            bVar.f24561d.execute(new vh.a(bVar, 0));
        }
    }

    public final void e() {
        synchronized (((Map) this.f25911b)) {
            int i6 = 2;
            ((Map) this.f25911b).values().stream().filter(new ld.e(i6)).map(new com.android.systemui.plugins.omni.c(i6)).forEach(new com.honeyspace.gesture.presentation.g(1));
        }
    }

    public final void f(List list) {
        this.f25913d = list;
        g(list, (Comparator) this.f25915f);
    }

    public final void g(List list, Comparator comparator) {
        ((Strategy) this.f25914e).clear();
        List<h> listConvert = ((Strategy) this.f25914e).convert(list, comparator);
        k.m(listConvert, "elements");
        List list2 = (List) this.f25910a;
        list2.clear();
        list2.addAll(listConvert);
        for (q qVar : (List) this.f25912c) {
            t1.h hVar = qVar.f2692a.f2769e;
            if (hVar != null) {
                t1.c cVar = hVar.f22714e;
                cVar.getClass();
                x1.b.c(cVar, "submitList list=" + list2.size());
                ArrayList arrayList = cVar.f22699e;
                arrayList.clear();
                arrayList.addAll(list2);
                HashMap map = cVar.f22701i;
                map.clear();
                ArrayList arrayList2 = new ArrayList();
                LocaleList locales = cVar.f22704l.getResources().getConfiguration().getLocales();
                if (locales.size() == 0) {
                    locales = new LocaleList(Locale.ENGLISH);
                }
                AlphabeticIndex alphabeticIndex = new AlphabeticIndex(locales.get(0));
                int size = locales.size();
                for (int i6 = 1; i6 < size; i6++) {
                    alphabeticIndex.addLabels(locales.get(i6));
                }
                alphabeticIndex.addLabels(Locale.ENGLISH);
                AlphabeticIndex.ImmutableIndex immutableIndexBuildImmutableIndex = alphabeticIndex.buildImmutableIndex();
                ArrayList arrayList3 = cVar.f22700h;
                cVar.f22703k = new int[arrayList3.size()];
                for (int i10 = 0; i10 < arrayList3.size(); i10++) {
                    h hVar2 = (h) arrayList3.get(i10);
                    if (hVar2 instanceof p2.c) {
                        String label = ((p2.c) hVar2).getLabel();
                        if (TextUtils.isEmpty(label)) {
                            label = "";
                        }
                        String label2 = immutableIndexBuildImmutableIndex.getBucket(immutableIndexBuildImmutableIndex.getBucketIndex(label)).getLabel();
                        if (!map.containsKey(label2)) {
                            arrayList2.add(label2);
                            map.put(label2, Integer.valueOf(i10));
                        }
                        cVar.f22703k[i10] = arrayList2.size() - 1;
                    }
                }
                String[] strArr = new String[arrayList2.size()];
                cVar.f22702j = strArr;
                arrayList2.toArray(strArr);
                cVar.getFilter().filter(cVar.f22705m);
            }
            qVar.f2693b.run();
        }
    }

    public a(Drawable.Callback callback) {
        this.f25910a = new android.support.v4.media.n(15, (android.support.v4.media.e) null);
        this.f25911b = new HashMap();
        this.f25912c = new HashMap();
        this.f25915f = ".ttf";
        this.f25914e = null;
        if (!(callback instanceof View)) {
            m4.b.b("LottieDrawable must be inside of a view for images to work.");
            this.f25913d = null;
        } else {
            this.f25913d = ((View) callback).getContext().getAssets();
        }
    }

    public a(LifecycleOwner lifecycleOwner, ExecutorService executorService) {
        this.f25911b = new androidx.collection.b();
        this.f25914e = new Handler(Looper.getMainLooper());
        this.f25910a = Arrays.asList("command://com.android.settings.command/dark_mode", "command://com.android.settings.command/notification_popup_style");
        this.f25915f = null;
        Log.i("CommandLiveHost", "CommandLiveHost: owner=" + ((LifecycleOwner) this.f25912c));
        this.f25912c = lifecycleOwner;
        this.f25913d = executorService;
    }

    public a(CoordinatorLayout coordinatorLayout, jl.a aVar, CoordinatorLayout coordinatorLayout2, AppBarLayout appBarLayout, CollapsingToolbarLayout collapsingToolbarLayout, Toolbar toolbar) {
        this.f25910a = coordinatorLayout;
        this.f25911b = aVar;
        this.f25912c = coordinatorLayout2;
        this.f25913d = appBarLayout;
        this.f25914e = collapsingToolbarLayout;
        this.f25915f = toolbar;
    }
}
