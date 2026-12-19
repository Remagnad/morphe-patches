package s9;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconStyle;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class n extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22223e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c9.i0 f22224h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f22225i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f22226j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f22227k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(c9.i0 i0Var, i0 i0Var2, c9.w0 w0Var, int i6, int i10) {
        super(2);
        this.f22223e = i10;
        this.f22224h = i0Var;
        this.f22225i = i0Var2;
        this.f22226j = w0Var;
        this.f22227k = i6;
    }

    public final void a(View view, u9.c cVar) {
        String str;
        Boolean bool;
        z0 z0Var;
        boolean z2 = true;
        int i6 = this.f22223e;
        int i10 = 0;
        i0 i0Var = this.f22225i;
        c9.i0 i0Var2 = this.f22224h;
        int i11 = this.f22227k;
        c9.w0 w0Var = this.f22226j;
        switch (i6) {
            case 0:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                String str2 = w0Var.f4268a;
                if (gi.k.d(str2, "SUGGESTED_APPS")) {
                    c9.b bVar = (c9.b) i0Var2;
                    i0Var.getClass();
                    HashMap map = new HashMap();
                    map.put("det", "INIT_STATE");
                    int i12 = i0Var.f22181h.f22165c.f10518q;
                    if (i11 < i12) {
                        str = String.format(Locale.ENGLISH, "0%d", Arrays.copyOf(new Object[]{Integer.valueOf(i11)}, 1));
                        gi.k.l(str, "format(locale, format, *args)");
                    } else {
                        str = String.format(Locale.ENGLISH, "1%d", Arrays.copyOf(new Object[]{Integer.valueOf(i11 % i12)}, 1));
                        gi.k.l(str, "format(locale, format, *args)");
                    }
                    map.put(SALoggingUtils.SA_POSITION, "INIT_".concat(str));
                    map.put(SALogging.Constants.Detail.KEY_TYPE, bVar.f4181r);
                    map.put("packagename", bVar.f4176m);
                    i9.c.f14208e.b(SALogging.Constants.Screen.HOME_SELECTED, map);
                } else if (gi.k.d(str2, "AppTask")) {
                    i0Var.getClass();
                    HashMap map2 = new HashMap();
                    String str3 = String.format(Locale.ENGLISH, "%02d", Arrays.copyOf(new Object[]{Integer.valueOf(i11)}, 1));
                    gi.k.l(str3, "format(locale, format, *args)");
                    map2.put(SALoggingUtils.SA_POSITION, "INIT_".concat(str3));
                    i9.c.f14208e.b("114", map2);
                    i0.b(i0Var, w0Var, i11);
                }
                i0Var.f22182i.a(String.valueOf(cVar.f23710d));
                StateFlow stateFlow = cVar.f23717k;
                c9.b bVar2 = (c9.b) i0Var2;
                AppItem appItem = new AppItem(-1, new MutableLiveData(stateFlow != null ? (Drawable) stateFlow.getValue() : null), new MutableLiveData(cVar.f23710d), null, new MutableLiveData(0), null, new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null)), null, null, null, null, null, null, new ComponentKey(new ComponentName(bVar2.f4176m, bVar2.f4177n), UserHandleWrapper.INSTANCE.getUserHandle(bVar2.f4178o)), null, false, 0, 122792, null);
                LogTagBuildersKt.info(i0Var, "Run to " + appItem.getLabel() + " " + appItem.getComponent().getComponentName() + "}");
                e eVar = i0Var.f22182i;
                eVar.getClass();
                Context context = i0Var.f22180e;
                gi.k.m(context, "context");
                eVar.b();
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new d(appItem, context, eVar, null), 3, null);
                ComponentKey component = appItem.getComponent();
                long jCurrentTimeMillis = System.currentTimeMillis();
                gi.k.m(component, "componentKey");
                o9.n nVar = eVar.f22132e;
                nVar.getClass();
                f9.j jVar = nVar.f18702e;
                jVar.getClass();
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new f9.h(jVar, component, jCurrentTimeMillis, null), 3, null);
                return;
            case 1:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                Intent intent = i0Var2.f4212i;
                Context context2 = view.getContext();
                gi.k.l(context2, "v.context");
                uh.a.N(i0Var2, intent, context2, i0Var.f22182i);
                i0Var.f22182i.a(w0Var.f4269b);
                i9.c.f14208e.getClass();
                i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, i11, w0Var.f4268a);
                i0.b(i0Var, w0Var, i11);
                return;
            case 2:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                try {
                    Intent intent2 = i0Var2.f4212i;
                    Context context3 = view.getContext();
                    gi.k.l(context3, "v.context");
                    uh.a.N(i0Var2, intent2, context3, i0Var.f22182i);
                    i0Var.f22182i.a(w0Var.f4269b);
                    i9.c cVar2 = i9.c.f14208e;
                    String str4 = w0Var.f4268a;
                    List listSubList = w0Var.f4272e.subList(0, i11 + 1);
                    if (!(listSubList instanceof Collection) || !listSubList.isEmpty()) {
                        Iterator it = listSubList.iterator();
                        while (it.hasNext()) {
                            if ((((c9.i0) it.next()) instanceof c9.d0) && (i10 = i10 + 1) < 0) {
                                uh.a.j0();
                                throw null;
                            }
                        }
                    }
                    cVar2.getClass();
                    i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, i11 - i10, str4);
                } catch (ActivityNotFoundException e3) {
                    LogTagBuildersKt.info(i0Var, "Activity not found : " + e3.getMessage());
                }
                i0.b(i0Var, w0Var, i11);
                return;
            case 3:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                if (gi.k.d(w0Var.f4268a, "SUGGESTED_DIRECTORY")) {
                    i9.c.f14208e.f("110", i11 == 0 ? "downloads" : "screenshots");
                } else {
                    String str5 = w0Var.f4268a;
                    if (gi.k.d(str5, "com.samsung.android.app.galaxyfinder/moreoptions")) {
                        i9.c cVar3 = i9.c.f14208e;
                        if (i11 > 0) {
                            str5 = str5 + i11;
                        }
                        cVar3.getClass();
                        i9.c.e(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, i11, str5);
                        i0.b(i0Var, w0Var, i11);
                    }
                }
                Intent intent3 = i0Var2.f4212i;
                Context context4 = view.getContext();
                gi.k.l(context4, "v.context");
                uh.a.N(i0Var2, intent3, context4, i0Var.f22182i);
                return;
            case 4:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                boolean z3 = i0Var2 instanceof c9.c;
                if (z3) {
                    ShortcutInfo shortcutInfo = ((c9.c) i0Var2).f4182m;
                    if (shortcutInfo != null) {
                        Context context5 = i0Var.f22180e;
                        e eVar2 = i0Var.f22182i;
                        Object systemService = context5.getSystemService("launcherapps");
                        gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
                        try {
                            ((LauncherApps) systemService).startShortcut(shortcutInfo.getPackage(), shortcutInfo.getId(), i0.a(i0Var, shortcutInfo).getSourceBounds(), null, shortcutInfo.getUserHandle());
                            if (eVar2.f22144s != 4) {
                                z2 = false;
                            }
                            if (z2 && (z0Var = eVar2.f22145t) != null) {
                                ((r9.j) z0Var).a();
                            }
                        } catch (Exception e10) {
                            LogTagBuildersKt.info(i0Var, "launcherApps Exception: " + e10.getMessage());
                        }
                    }
                    bool = Boolean.TRUE;
                    break;
                } else {
                    bool = null;
                }
                if (bool == null) {
                    Intent intent4 = i0Var2.f4212i;
                    Context context6 = view.getContext();
                    gi.k.l(context6, "v.context");
                    uh.a.N(i0Var2, intent4, context6, i0Var.f22182i);
                }
                i0Var.f22182i.a(w0Var.f4269b);
                String str6 = "";
                if (z3) {
                    ShortcutInfo shortcutInfo2 = ((c9.c) i0Var2).f4182m;
                    String str7 = shortcutInfo2 != null ? shortcutInfo2.getPackage() : null;
                    i9.c.f14208e.a("213", str7 != null ? str7 : "", SALoggingUtils.SA_POSITION, String.valueOf(i11));
                } else {
                    i9.c cVar4 = i9.c.f14208e;
                    if (i0Var2 instanceof c9.t) {
                        str6 = "com.netflix.mediaclient";
                    } else if (i0Var2 instanceof c9.o) {
                        str6 = "com.iloen.melon/";
                    } else if (i0Var2 instanceof c9.b0) {
                        str6 = "com.spotify.music/";
                    }
                    cVar4.a("211", str6, SALoggingUtils.SA_POSITION, String.valueOf(i11));
                }
                i0.b(i0Var, w0Var, i11);
                return;
            default:
                gi.k.m(view, "v");
                gi.k.m(cVar, "cardItem");
                Intent intent5 = i0Var2.f4212i;
                Context context7 = view.getContext();
                gi.k.l(context7, "v.context");
                uh.a.N(i0Var2, intent5, context7, i0Var.f22182i);
                HashMap map3 = new HashMap();
                map3.put("det", w0Var.f4268a);
                map3.put("google", String.valueOf(i11));
                i9.c.f14208e.b(SALogging.Constants.Screen.HOME_FOLDER_QUICK_OPTIONS, map3);
                return;
        }
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f22223e) {
            case 0:
                a((View) obj, (u9.c) obj2);
                break;
            case 1:
                a((View) obj, (u9.c) obj2);
                break;
            case 2:
                a((View) obj, (u9.c) obj2);
                break;
            case 3:
                a((View) obj, (u9.c) obj2);
                break;
            case 4:
                a((View) obj, (u9.c) obj2);
                break;
            default:
                a((View) obj, (u9.c) obj2);
                break;
        }
        return nVar;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(c9.w0 w0Var, int i6, i0 i0Var, c9.i0 i0Var2) {
        super(2);
        this.f22223e = 3;
        this.f22226j = w0Var;
        this.f22227k = i6;
        this.f22225i = i0Var;
        this.f22224h = i0Var2;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(c9.w0 w0Var, i0 i0Var, c9.i0 i0Var2, int i6) {
        super(2);
        this.f22223e = 0;
        this.f22226j = w0Var;
        this.f22225i = i0Var;
        this.f22224h = i0Var2;
        this.f22227k = i6;
    }
}
