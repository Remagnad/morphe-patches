package qh;

import android.app.ActivityOptions;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.FrameLayout;
import androidx.appcompat.widget.b3;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewStubProxy;
import androidx.datastore.preferences.protobuf.a0;
import androidx.datastore.preferences.protobuf.o;
import androidx.fragment.app.y;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.flags.FlagManager;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.data.SharedDataConstants;
import eb.a4;
import eb.b4;
import eb.c4;
import eb.k3;
import eb.m3;
import eb.v3;
import eb.w3;
import eb.x3;
import eb.y3;
import eb.z3;
import g1.g;
import g1.q;
import g1.r;
import i1.i;
import j1.f;
import java.io.FileInputStream;
import java.lang.ref.Reference;
import java.lang.reflect.InvocationTargetException;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.logging.Logger;
import k3.e;
import k4.h0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.z;
import ma.c;
import mm.n;
import nm.u;
import nn.b;
import nn.d0;
import nn.h;
import nn.k;
import nn.m;
import r9.p;
import te.d;
import tn.c0;

/* JADX INFO: loaded from: classes2.dex */
public class a implements b, k, m, c0, CoroutineContext.Key, g1.b, te.b, d, g1.k, jc.a, h0, e, c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static a f20935e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static a f20936h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final a f20937i = new a();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final a f20938j = new a();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a f20939k = new a();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final a f20940l = new a();

    public /* synthetic */ a() {
    }

    /* JADX WARN: Code duplicated, block: B:25:0x006f  */
    /* JADX WARN: Code duplicated, block: B:36:0x0096  */
    /* JADX WARN: Code duplicated, block: B:38:0x0099  */
    /* JADX WARN: Code duplicated, block: B:42:0x0098 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:44:? A[LOOP:0: B:23:0x0069->B:44:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x0087 -> B:23:0x0069). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:33:0x008a -> B:23:0x0069). Please report as a decompilation issue!!! */
    public static final Object q(a aVar, List list, g1.c0 c0Var, Continuation continuation) throws Throwable {
        g1.e eVar;
        List list2;
        Iterator it;
        z zVar;
        Throwable th2;
        um.c cVar;
        aVar.getClass();
        if (continuation instanceof g1.e) {
            eVar = (g1.e) continuation;
            int i6 = eVar.f11456k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                eVar.f11456k = i6 - Integer.MIN_VALUE;
            } else {
                eVar = new g1.e(aVar, continuation);
            }
        } else {
            eVar = new g1.e(aVar, continuation);
        }
        Object obj = eVar.f11454i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = eVar.f11456k;
        if (i10 != 0) {
            if (i10 == 1) {
                list2 = (List) eVar.f11452e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = eVar.f11453h;
                zVar = (z) eVar.f11452e;
                try {
                    uh.a.l0(obj);
                } catch (Throwable th3) {
                    Object obj2 = zVar.f16619e;
                    if (obj2 == null) {
                        zVar.f16619e = th3;
                    } else {
                        k9.c.b((Throwable) obj2, th3);
                    }
                }
            }
            while (it.hasNext()) {
                cVar = (um.c) it.next();
                eVar.f11452e = zVar;
                eVar.f11453h = it;
                eVar.f11456k = 2;
                if (cVar.invoke(eVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            th2 = (Throwable) zVar.f16619e;
            if (th2 == null) {
                return n.f17980a;
            }
            throw th2;
        }
        uh.a.l0(obj);
        ArrayList arrayList = new ArrayList();
        g gVar = new g(list, arrayList, null);
        eVar.f11452e = arrayList;
        eVar.f11456k = 1;
        if (c0Var.a(gVar, eVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        list2 = arrayList;
        z zVar2 = new z();
        it = list2.iterator();
        zVar = zVar2;
        while (it.hasNext()) {
            cVar = (um.c) it.next();
            eVar.f11452e = zVar;
            eVar.f11453h = it;
            eVar.f11456k = 2;
            if (cVar.invoke(eVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        th2 = (Throwable) zVar.f16619e;
        if (th2 == null) {
            return n.f17980a;
        }
        throw th2;
    }

    public static Socket s(h hVar, nn.a aVar, qn.e eVar) {
        for (qn.b bVar : hVar.f18405d) {
            if (bVar.g(aVar, null)) {
                if ((bVar.f21046h != null) && bVar != eVar.b()) {
                    if (eVar.f21070n != null || eVar.f21066j.f21052n.size() != 1) {
                        throw new IllegalStateException();
                    }
                    Reference reference = (Reference) eVar.f21066j.f21052n.get(0);
                    Socket socketC = eVar.c(true, false, false);
                    eVar.f21066j = bVar;
                    bVar.f21052n.add(reference);
                    return socketC;
                }
            }
        }
        return null;
    }

    public static void u(h hVar, nn.a aVar, qn.e eVar, d0 d0Var) {
        for (qn.b bVar : hVar.f18405d) {
            if (bVar.g(aVar, d0Var)) {
                eVar.a(bVar, true);
                return;
            }
        }
    }

    public static ActivityOptions v() {
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        try {
            ActivityOptions.class.getMethod("setStartedFromWindowTypeLauncher", Boolean.TYPE).invoke(activityOptionsMakeBasic, Boolean.TRUE);
        } catch (IllegalAccessException e3) {
            Log.e("ActivityOptionsWrapper", "Fail to get app launch activity option: " + e3);
        } catch (NoSuchMethodException e10) {
            Log.e("ActivityOptionsWrapper", "Fail to get app launch activity option: " + e10);
        } catch (InvocationTargetException e11) {
            Log.e("ActivityOptionsWrapper", "Fail to get app launch activity option: " + e11);
        }
        return activityOptionsMakeBasic;
    }

    public static String w(int i6) {
        com.honeyspace.ui.common.parser.a.u(1, ParserConstants.ATTR_SCREEN);
        if (i6 != 0) {
            if (i6 == 1) {
                return SALogging.Constants.Screen.APPS_FOLDER_PRIMARY;
            }
            if (i6 != 2) {
                return null;
            }
        }
        return SALogging.Constants.Screen.HOME_FOLDER_PAGE;
    }

    public static boolean x(e2.g gVar, e2.h hVar) {
        gi.k.m(gVar, "<this>");
        if (hVar == gVar) {
            return true;
        }
        return gi.k.d(gVar.a(), hVar.f9211e) && gi.k.d(gVar.c(), hVar.f9212h) && gi.k.d(gVar.d(), androidx.picker.features.composable.title.a.Title) && gi.k.d(gVar.b(), hVar.f9213i);
    }

    public static boolean y(ContextWrapper contextWrapper) {
        boolean z2;
        long longVersionCode;
        if (contextWrapper == null) {
            return false;
        }
        PackageManager packageManager = contextWrapper.getPackageManager();
        gi.k.l(packageManager, "context.packageManager");
        try {
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo("com.samsung.android.voc", PackageManager.ApplicationInfoFlags.of(0L));
            gi.k.l(applicationInfo, "{\n                pm.get…lags.of(0))\n            }");
            z2 = applicationInfo.enabled;
        } catch (PackageManager.NameNotFoundException unused) {
            z2 = false;
        }
        if (!z2) {
            return false;
        }
        try {
            longVersionCode = contextWrapper.getPackageManager().getPackageInfo("com.samsung.android.voc", 0).getLongVersionCode();
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("PackageUtils", "getVersion: " + e3);
            longVersionCode = -1;
        }
        return longVersionCode >= 170001000;
    }

    public void A(Object obj, q qVar) {
        androidx.datastore.preferences.protobuf.z zVarA;
        Map mapUnmodifiableMap = Collections.unmodifiableMap(((j1.a) ((f) obj)).f14706a);
        gi.k.l(mapUnmodifiableMap, "unmodifiableMap(preferencesMap)");
        i1.c cVarL = i1.e.l();
        for (Map.Entry entry : mapUnmodifiableMap.entrySet()) {
            j1.d dVar = (j1.d) entry.getKey();
            Object value = entry.getValue();
            String str = dVar.f14712a;
            if (value instanceof Boolean) {
                i1.h hVarZ = i.z();
                boolean zBooleanValue = ((Boolean) value).booleanValue();
                hVarZ.c();
                i.n((i) hVarZ.f1889h, zBooleanValue);
                zVarA = hVarZ.a();
            } else if (value instanceof Float) {
                i1.h hVarZ2 = i.z();
                float fFloatValue = ((Number) value).floatValue();
                hVarZ2.c();
                i.o((i) hVarZ2.f1889h, fFloatValue);
                zVarA = hVarZ2.a();
            } else if (value instanceof Double) {
                i1.h hVarZ3 = i.z();
                double dDoubleValue = ((Number) value).doubleValue();
                hVarZ3.c();
                i.l((i) hVarZ3.f1889h, dDoubleValue);
                zVarA = hVarZ3.a();
            } else if (value instanceof Integer) {
                i1.h hVarZ4 = i.z();
                int iIntValue = ((Number) value).intValue();
                hVarZ4.c();
                i.p((i) hVarZ4.f1889h, iIntValue);
                zVarA = hVarZ4.a();
            } else if (value instanceof Long) {
                i1.h hVarZ5 = i.z();
                long jLongValue = ((Number) value).longValue();
                hVarZ5.c();
                i.i((i) hVarZ5.f1889h, jLongValue);
                zVarA = hVarZ5.a();
            } else if (value instanceof String) {
                i1.h hVarZ6 = i.z();
                hVarZ6.c();
                i.j((i) hVarZ6.f1889h, (String) value);
                zVarA = hVarZ6.a();
            } else {
                if (!(value instanceof Set)) {
                    throw new IllegalStateException(gi.k.U(value.getClass().getName(), "PreferencesSerializer does not support type: "));
                }
                i1.h hVarZ7 = i.z();
                i1.f fVarM = i1.g.m();
                fVarM.c();
                i1.g.j((i1.g) fVarM.f1889h, (Set) value);
                hVarZ7.c();
                i.k((i) hVarZ7.f1889h, fVarM);
                zVarA = hVarZ7.a();
            }
            cVarL.getClass();
            str.getClass();
            cVarL.c();
            i1.e.j((i1.e) cVarL.f1889h).put(str, (i) zVarA);
        }
        i1.e eVar = (i1.e) cVarL.a();
        int iA = eVar.a();
        Logger logger = o.f1832d;
        if (iA > 4096) {
            iA = 4096;
        }
        androidx.datastore.preferences.protobuf.n nVar = new androidx.datastore.preferences.protobuf.n(qVar, iA);
        eVar.c(nVar);
        if (nVar.f1826h > 0) {
            nVar.e0();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // te.d
    public void a(MutableLiveData mutableLiveData, String str, CharSequence charSequence) {
        gi.k.m(mutableLiveData, "descriptionData");
        gi.k.m(str, "format");
        gi.k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        if (((String) mutableLiveData.getValue()) != null) {
            String str2 = String.format(str, Arrays.copyOf(new Object[]{charSequence}, 1));
            gi.k.l(str2, "format(format, *args)");
            mutableLiveData.setValue(str2);
        }
    }

    @Override // jc.a
    public void b(fc.f fVar, fc.i iVar) {
    }

    @Override // k4.h0
    public Object c(l4.b bVar, float f10) {
        boolean z2 = bVar.f0() == 1;
        if (z2) {
            bVar.N();
        }
        double dC0 = bVar.c0();
        double dC1 = bVar.c0();
        double dC2 = bVar.c0();
        double dC3 = bVar.f0() == 7 ? bVar.c0() : 1.0d;
        if (z2) {
            bVar.Y();
        }
        if (dC0 <= 1.0d && dC1 <= 1.0d && dC2 <= 1.0d) {
            dC0 *= 255.0d;
            dC1 *= 255.0d;
            dC2 *= 255.0d;
            if (dC3 <= 1.0d) {
                dC3 *= 255.0d;
            }
        }
        return Integer.valueOf(Color.argb((int) dC3, (int) dC0, (int) dC1, (int) dC2));
    }

    @Override // jc.a
    public void d(fc.i iVar, AppItem appItem) {
        gi.k.m(iVar, ParserConstants.TAG_ITEM);
    }

    @Override // ma.c
    public void e() {
    }

    @Override // jc.a
    public void f(ArrayList arrayList, jc.c cVar) {
    }

    @Override // te.d
    public void g(ViewStubProxy viewStubProxy, final LifecycleOwner lifecycleOwner, final um.c cVar) {
        gi.k.m(lifecycleOwner, "lifecycleOwner");
        gi.k.m(cVar, "inflatedSetter");
        viewStubProxy.setOnInflateListener(new ViewStub.OnInflateListener() { // from class: ie.t0
            @Override // android.view.ViewStub.OnInflateListener
            public final void onInflate(ViewStub viewStub, View view) {
                LifecycleOwner lifecycleOwner2 = lifecycleOwner;
                gi.k.m(lifecycleOwner2, "$lifecycleOwner");
                um.c cVar2 = cVar;
                gi.k.m(cVar2, "$inflatedSetter");
                de.m mVar = (de.m) DataBindingUtil.getBinding(view);
                if (mVar != null) {
                    mVar.setLifecycleOwner(lifecycleOwner2);
                    gi.k.l(view, "inflated");
                    cVar2.invoke(view);
                }
            }
        });
    }

    @Override // te.d
    public void h(int i6, View view) {
        gi.k.m(view, "taskLock");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.width = i6;
            layoutParams2.height = i6;
            view.setLayoutParams(layoutParams2);
        }
        FloatingActionButton floatingActionButton = view instanceof FloatingActionButton ? (FloatingActionButton) view : null;
        if (floatingActionButton != null) {
            floatingActionButton.setCustomSize(i6);
        }
    }

    @Override // jc.a
    public String i() {
        return "";
    }

    @Override // ma.c
    public void j(List list, List list2, boolean z2, boolean z3, boolean z9, boolean z10, um.a aVar, r rVar) {
        gi.k.m(list, "removed");
        gi.k.m(list2, "updated");
    }

    @Override // ma.c
    public void k(ha.e eVar, AppItem appItem) {
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
    }

    @Override // jc.a
    public void l(fc.i iVar, um.a aVar) {
    }

    @Override // ma.c
    public void m(List list) {
        gi.k.m(list, "positions");
    }

    @Override // te.b
    public float n(View view) {
        float translationY = view.getTranslationY() + ((view.getBottom() + view.getTop()) / 2);
        Object parent = view.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.View");
        float height = ((View) parent).getHeight() / 2.0f;
        return k9.c.j(Math.abs(translationY - height) / height, 0.0f, 1.0f);
    }

    @Override // ma.c
    public void o(ha.e eVar, p pVar) {
    }

    @Override // ma.c
    public void p() {
    }

    public k3.f r(k3.d dVar) {
        return new l3.g(dVar.f16049a, dVar.f16050b, dVar.f16051c, dVar.f16052d, dVar.f16053e);
    }

    public b4 t(boolean z2, c4 c4Var, boolean z3, boolean z9) {
        mm.f fVarJ;
        mm.f fVarJ2;
        mm.f fVarJ3;
        mm.f fVarJ4;
        m3 m3Var = m3.f9477s;
        k3 k3Var = k3.f9434s;
        w3 w3Var = w3.f9621s;
        int i6 = 0;
        if (!z2) {
            if (z9) {
                fVarJ = w3Var.J(c4Var);
            } else {
                a4[] a4VarArrValues = a4.values();
                int length = a4VarArrValues.length;
                int i10 = 0;
                while (true) {
                    if (i10 >= length) {
                        throw new NoSuchElementException("Array contains no element matching the predicate.");
                    }
                    a4 a4Var = a4VarArrValues[i10];
                    if (a4Var.f9279e.Y(c4Var)) {
                        fVarJ = a4Var.f9279e.J(c4Var);
                        break;
                    }
                    i10++;
                }
            }
            if (z9) {
                fVarJ2 = k3Var.J(c4Var);
            } else {
                if (!z3) {
                    z3[] z3VarArrValues = z3.values();
                    int length2 = z3VarArrValues.length;
                    while (i6 < length2) {
                        z3 z3Var = z3VarArrValues[i6];
                        if (z3Var.f9664e.Y(c4Var)) {
                            fVarJ2 = z3Var.f9664e.J(c4Var);
                        } else {
                            i6++;
                        }
                    }
                    throw new NoSuchElementException("Array contains no element matching the predicate.");
                }
                fVarJ2 = m3Var.J(c4Var);
            }
            return new b4(((Number) fVarJ.f17967h).floatValue(), ((Number) fVarJ.f17966e).intValue(), ((Number) fVarJ2.f17966e).intValue(), ((Number) fVarJ2.f17967h).floatValue());
        }
        if (z9) {
            fVarJ3 = k3Var.J(c4Var);
        } else if (z3) {
            fVarJ3 = m3Var.J(c4Var);
        } else {
            x3[] x3VarArrValues = x3.values();
            int length3 = x3VarArrValues.length;
            int i11 = 0;
            while (true) {
                if (i11 >= length3) {
                    throw new NoSuchElementException("Array contains no element matching the predicate.");
                }
                x3 x3Var = x3VarArrValues[i11];
                if (x3Var.f9639e.Y(c4Var)) {
                    fVarJ3 = x3Var.f9639e.J(c4Var);
                    break;
                }
                i11++;
            }
        }
        if (z9) {
            fVarJ4 = w3Var.J(c4Var);
        } else {
            if (!z3) {
                y3[] y3VarArrValues = y3.values();
                int length4 = y3VarArrValues.length;
                while (i6 < length4) {
                    y3 y3Var = y3VarArrValues[i6];
                    if (y3Var.f9650e.Y(c4Var)) {
                        fVarJ4 = y3Var.f9650e.J(c4Var);
                    } else {
                        i6++;
                    }
                }
                throw new NoSuchElementException("Array contains no element matching the predicate.");
            }
            fVarJ4 = v3.f9601s.J(c4Var);
        }
        return new b4(((Number) fVarJ4.f17967h).floatValue(), ((Number) fVarJ4.f17966e).intValue(), ((Number) fVarJ3.f17966e).intValue(), ((Number) fVarJ3.f17967h).floatValue());
    }

    public j1.a z(FileInputStream fileInputStream) throws g1.a {
        try {
            i1.e eVarM = i1.e.m(fileInputStream);
            j1.a aVar = new j1.a(false);
            j1.e[] eVarArr = (j1.e[]) Arrays.copyOf(new j1.e[0], 0);
            gi.k.m(eVarArr, "pairs");
            aVar.b();
            if (eVarArr.length > 0) {
                j1.e eVar = eVarArr[0];
                throw null;
            }
            Map mapK = eVarM.k();
            gi.k.l(mapK, "preferencesProto.preferencesMap");
            for (Map.Entry entry : mapK.entrySet()) {
                String str = (String) entry.getKey();
                i iVar = (i) entry.getValue();
                gi.k.l(str, FlagManager.EXTRA_NAME);
                gi.k.l(iVar, "value");
                int iY = iVar.y();
                switch (iY == 0 ? -1 : j1.h.f14716a[b3.g(iY)]) {
                    case -1:
                        throw new g1.a("Value case is null.");
                    case 0:
                    default:
                        throw new y();
                    case 1:
                        aVar.e(tm.a.b(str), Boolean.valueOf(iVar.q()));
                        break;
                    case 2:
                        aVar.e(new j1.d(str), Float.valueOf(iVar.t()));
                        break;
                    case 3:
                        aVar.e(new j1.d(str), Double.valueOf(iVar.s()));
                        break;
                    case 4:
                        aVar.e(tm.a.S(str), Integer.valueOf(iVar.u()));
                        break;
                    case 5:
                        aVar.e(new j1.d(str), Long.valueOf(iVar.v()));
                        break;
                    case 6:
                        j1.d dVar = new j1.d(str);
                        String strW = iVar.w();
                        gi.k.l(strW, "value.string");
                        aVar.e(dVar, strW);
                        break;
                    case 7:
                        j1.d dVar2 = new j1.d(str);
                        a0 a0VarL = iVar.x().l();
                        gi.k.l(a0VarL, "value.stringSet.stringsList");
                        aVar.e(dVar2, nm.m.a1(a0VarL));
                        break;
                    case 8:
                        throw new g1.a("Value not set.");
                }
            }
            Map mapUnmodifiableMap = Collections.unmodifiableMap(aVar.f14706a);
            gi.k.l(mapUnmodifiableMap, "unmodifiableMap(preferencesMap)");
            return new j1.a(u.B0(mapUnmodifiableMap), true);
        } catch (androidx.datastore.preferences.protobuf.d0 e3) {
            throw new g1.a(e3);
        }
    }

    public /* synthetic */ a(Object obj) {
    }

    public /* synthetic */ a(Object obj, Object obj2) {
    }

    public a(String str, long j10) {
    }

    public a(Context context, zf.b bVar, zf.c cVar) {
    }

    public a(String str, String str2, long j10, String str3) {
    }
}
