package com.samsung.app.honeyspace.edge.appsedge.app;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import bi.c;
import bi.d;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import gi.k;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import ki.b;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.j;
import mm.n;
import nm.m;
import ti.e0;
import ti.w;
import uh.a;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsEdgeDataProvider extends ContentProvider {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f7689j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f7690e = k.G(new c(this, 1));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7691h = k.G(new c(this, 0));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7692i = k.G(new c(this, 2));

    /* JADX WARN: Code duplicated, block: B:23:0x0065  */
    /* JADX WARN: Code duplicated, block: B:29:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(AppsEdgeDataProvider appsEdgeDataProvider, Continuation continuation) {
        d dVar;
        w wVar;
        e0 e0Var;
        appsEdgeDataProvider.getClass();
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f3825k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f3825k = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(appsEdgeDataProvider, continuation);
            }
        } else {
            dVar = new d(appsEdgeDataProvider, continuation);
        }
        Object obj = dVar.f3823i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f3825k;
        if (i10 == 0) {
            a.l0(obj);
            wVar = (w) appsEdgeDataProvider.f7691h.getValue();
            if (wVar != null) {
                dVar.f3821e = appsEdgeDataProvider;
                dVar.f3822h = wVar;
                dVar.f3825k = 1;
                if (wVar.g(dVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                e0Var = (e0) appsEdgeDataProvider.f7692i.getValue();
                if (e0Var != null) {
                    dVar.f3821e = null;
                    dVar.f3822h = null;
                    dVar.f3825k = 2;
                    if (e0Var.a(wVar, dVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else if (i10 == 1) {
            w wVar2 = dVar.f3822h;
            AppsEdgeDataProvider appsEdgeDataProvider2 = dVar.f3821e;
            a.l0(obj);
            wVar = wVar2;
            appsEdgeDataProvider = appsEdgeDataProvider2;
            e0Var = (e0) appsEdgeDataProvider.f7692i.getValue();
            if (e0Var != null) {
                dVar.f3821e = null;
                dVar.f3822h = null;
                dVar.f3825k = 2;
                if (e0Var.a(wVar, dVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
        }
        return n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:65:0x0121  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        String str3;
        Context context;
        Context context2;
        k.m(str, "method");
        switch (str.hashCode()) {
            case -1798302892:
                if (!str.equals("loggingAllApps")) {
                    return null;
                }
                int i6 = str2 != null ? Integer.parseInt(str2) : -1;
                if (i6 < 1) {
                    return null;
                }
                SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
                if (ModelFeature.Companion.isFoldModel()) {
                    boolean z2 = ki.c.f16551a;
                    if (b.a()) {
                        str3 = "EG_205_S1";
                    } else {
                        str3 = "EG_205";
                    }
                } else {
                    str3 = "EG_205";
                }
                String str4 = str3;
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                linkedHashMap.put("detail", i6 != 1 ? i6 != 2 ? "From Split view menu" : "From App list in Split" : "From Apps edge");
                sALoggingUtils.sendEvent(str4, (12 & 2) != 0 ? "" : "EG_2020", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : linkedHashMap);
                return null;
            case -1171694918:
                if (!str.equals("startMultiWindowGuideView") || (context = getContext()) == null) {
                    return null;
                }
                hi.a.b1(context);
                return null;
            case -1032038474:
                if (!str.equals("getAppsInfo")) {
                    return null;
                }
                Bundle bundle2 = new Bundle();
                ArrayList arrayList = new ArrayList();
                w wVar = (w) this.f7691h.getValue();
                if (wVar != null) {
                    for (i iVar : wVar.j()) {
                        int i10 = iVar.f24125c;
                        if (i10 == 0) {
                            arrayList.add(iVar.f24127e);
                        } else if (i10 == 4) {
                            String str5 = iVar.f24132j;
                            ArrayList arrayListX0 = str5 != null ? m.X0(dn.n.D0(str5, new String[]{";"})) : null;
                            if (arrayListX0 != null) {
                                int size = arrayListX0.size();
                                for (int type = PairAppsItem.PairInfo.COMPONENT1.getType(); type < size; type++) {
                                    if (!(((CharSequence) arrayListX0.get(type)).length() == 0)) {
                                        List listD0 = dn.n.D0((CharSequence) arrayListX0.get(type), new String[]{PairAppsItem.DELIMITER_USER_ID});
                                        if (!listD0.isEmpty()) {
                                            arrayList.add(listD0.get(0));
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                bundle2.putStringArrayList("apps_info", arrayList);
                return bundle2;
            case 446668988:
                if (!str.equals("clearAppsEdge")) {
                    return null;
                }
                BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new bi.b(this, null), 3, null);
                return null;
            case 1531924954:
                if (!str.equals("openPanel") || (context2 = getContext()) == null) {
                    return null;
                }
                new gi.b();
                gi.b.b(context2);
                return null;
            default:
                return null;
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }

    @Override // android.content.ContentProvider
    public final void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        try {
            w wVar = (w) this.f7691h.getValue();
            if (wVar != null) {
                for (i iVar : wVar.j()) {
                    if (printWriter != null) {
                        printWriter.println(String.valueOf(iVar));
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "uri");
        return -1;
    }
}
