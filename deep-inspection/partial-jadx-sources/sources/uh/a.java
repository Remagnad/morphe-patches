package uh;

import an.c;
import android.app.Activity;
import android.app.ActivityOptions;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.hardware.display.DisplayManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.provider.DocumentsContract;
import android.text.Html;
import android.util.Base64;
import android.util.Log;
import android.util.Size;
import android.view.ContextThemeWrapper;
import android.view.Display;
import android.view.InputDevice;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;
import bn.p;
import c9.i0;
import c9.x;
import c9.y;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.search.ui.honeypot.presentation.DexSearchPermissionDialogLaunchActivity;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.iconview.IconView;
import com.samsung.android.lib.episode.EternalContract;
import com.samsung.app.honeyspace.edge.settings.EdgeSettingProvider;
import com.sec.android.app.launcher.R;
import dagger.MembersInjector;
import dn.n;
import eb.c4;
import g0.d;
import g0.e;
import gi.k;
import h0.b;
import hk.z;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.CharConversionException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.StringTokenizer;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import kotlin.jvm.internal.h;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.Dispatchers;
import mm.f;
import mm.g;
import mm.m;
import nm.o;
import s9.l0;
import s9.z0;
import um.i;
import um.j;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a implements MembersInjector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static bk.a f24088e = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static bk.a f24089h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static bk.a f24090i = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static SharedPreferences f24092k = null;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static boolean f24093l = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final b f24091j = new b();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final gn.b[] f24094m = new gn.b[0];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final e2.b f24095n = new e2.b(5);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final e2.b f24096o = new e2.b(6);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final String[] f24097p = {ExternalMethodEvent.RANK, "xmlResId", ParserConstants.ATTR_CLASS_NAME, "iconResId", "intentAction", "intentTargetPackage", "intentTargetClass"};

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final String[] f24098q = {ExternalMethodEvent.RANK, "title", "summaryOn", "summaryOff", EternalContract.EXTRA_ENTRIES, "keywords", "screenTitle", ParserConstants.ATTR_CLASS_NAME, "iconResId", "intentAction", "intentTargetPackage", "intentTargetClass", "key", "user_id", "payload_type", "payload"};

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final String[] f24099r = {"parent_class", "parent_title", "child_class", "child_title"};

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final String[] f24100s = {"key"};

    public static int A(c4 c4Var) {
        IconView iconView = c4Var.f9314e;
        boolean horizontalStyle = iconView.getHorizontalStyle();
        int[] iArr = c4Var.f9310a;
        if (horizontalStyle) {
            return ((iconView.getHeight() - iconView.getIconStyle().getIconSize()) / 2) + iArr[1];
        }
        return iconView.getPaddingTop() + iArr[1];
    }

    public static int B(c4 c4Var) {
        int i6;
        int width;
        IconView iconView = c4Var.f9314e;
        boolean horizontalStyle = iconView.getHorizontalStyle();
        int[] iArr = c4Var.f9310a;
        if (horizontalStyle) {
            i6 = iArr[0];
            width = iconView.getPaddingStart();
        } else {
            i6 = iArr[0];
            width = (iconView.getWidth() - iconView.getIconStyle().getIconSize()) / 2;
        }
        return (iconView.getIconStyle().getIconSize() / 2) + width + i6;
    }

    public static final c C(Collection collection) {
        k.m(collection, "<this>");
        return new c(0, collection.size() - 1);
    }

    public static final f D(String str) {
        Object objN;
        k.m(str, "<this>");
        List listD0 = n.D0(str, new String[]{"/+/"});
        if (listD0.size() == 2) {
            if (((CharSequence) listD0.get(0)).length() > 0) {
                String str2 = (String) listD0.get(1);
                k.m(str2, "<this>");
                try {
                    Integer.parseInt(str2);
                    objN = Boolean.TRUE;
                } catch (Throwable th2) {
                    objN = n(th2);
                }
                Object obj = Boolean.FALSE;
                if (objN instanceof g) {
                    objN = obj;
                }
                if (((Boolean) objN).booleanValue()) {
                    return new f(Integer.valueOf(Integer.parseInt((String) listD0.get(1))), listD0.get(0));
                }
            }
        }
        return null;
    }

    public static final Intent E(Intent intent, String str) {
        byte[] bArrDecode = Base64.decode(str, 0);
        k.l(bArrDecode, "bytes");
        Parcel parcelObtain = Parcel.obtain();
        k.l(parcelObtain, "obtain()");
        parcelObtain.unmarshall(bArrDecode, 0, bArrDecode.length);
        parcelObtain.setDataPosition(0);
        Intent intent2 = new Intent();
        intent2.readFromParcel(parcelObtain);
        parcelObtain.recycle();
        return intent2;
    }

    public static final int F(List list) {
        k.m(list, "<this>");
        return list.size() - 1;
    }

    public static bk.a G() {
        if (f24089h == null) {
            f24089h = new bk.a(12);
        }
        return f24089h;
    }

    public static String H(BufferedInputStream bufferedInputStream) {
        StringBuilder sb2 = null;
        try {
            InputStreamReader inputStreamReader = new InputStreamReader(bufferedInputStream, StandardCharsets.UTF_8);
            try {
                BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                try {
                    char[] cArr = new char[ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION];
                    while (true) {
                        int i6 = bufferedReader.read(cArr);
                        if (i6 <= 0) {
                            break;
                        }
                        if (sb2 == null) {
                            sb2 = new StringBuilder(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
                        }
                        sb2.append(cArr, 0, i6);
                    }
                    bufferedReader.close();
                    inputStreamReader.close();
                    return sb2 == null ? "" : sb2.toString();
                } catch (Throwable th2) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                try {
                    inputStreamReader.close();
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                }
                throw th4;
            }
        } catch (IOException e3) {
            Log.e("Edge.BnRDocStorageAccessHelper", "getStreamData , Exception : %s" + e3.toString());
        }
    }

    public static final float I(View view, boolean z2) {
        return z2 ? view.getTranslationY() : view.getTranslationX();
    }

    public static void J(int i6, e eVar, androidx.constraintlayout.widget.e eVar2, boolean z2) {
        d dVar;
        d dVar2;
        d dVar3;
        d dVar4;
        if (eVar.f11387m) {
            return;
        }
        if (!(eVar instanceof g0.f) && eVar.x() && h(eVar)) {
            g0.f.R(eVar, eVar2, new b());
        }
        d dVarG = eVar.g(g0.c.LEFT);
        d dVarG2 = eVar.g(g0.c.RIGHT);
        int iC = dVarG.c();
        int iC2 = dVarG2.c();
        HashSet hashSet = dVarG.f11355a;
        if (hashSet != null && dVarG.f11357c) {
            for (Iterator it = hashSet.iterator(); it.hasNext(); it = it) {
                d dVar5 = (d) it.next();
                e eVar3 = dVar5.f11358d;
                int i10 = i6 + 1;
                boolean zH = h(eVar3);
                if (eVar3.x() && zH) {
                    g0.f.R(eVar3, eVar2, new b());
                }
                d dVar6 = eVar3.H;
                d dVar7 = eVar3.J;
                boolean z3 = (dVar5 == dVar6 && (dVar4 = dVar7.f11360f) != null && dVar4.f11357c) || (dVar5 == dVar7 && (dVar3 = dVar6.f11360f) != null && dVar3.f11357c);
                int i11 = eVar3.f11392o0[0];
                if (i11 != 3 || zH) {
                    if (!eVar3.x()) {
                        if (dVar5 == dVar6 && dVar7.f11360f == null) {
                            int iD = dVar6.d() + iC;
                            eVar3.F(iD, eVar3.o() + iD);
                            J(i10, eVar3, eVar2, z2);
                        } else if (dVar5 == dVar7 && dVar6.f11360f == null) {
                            int iD2 = iC - dVar7.d();
                            eVar3.F(iD2 - eVar3.o(), iD2);
                            J(i10, eVar3, eVar2, z2);
                        } else if (z3 && !eVar3.v()) {
                            c0(i10, eVar3, eVar2, z2);
                        }
                    }
                } else if (i11 == 3 && eVar3.f11399v >= 0 && eVar3.f11398u >= 0 && ((eVar3.f0 == 8 || (eVar3.f11395r == 0 && eVar3.V == 0.0f)) && !eVar3.v() && z3 && !eVar3.v())) {
                    d0(i10, eVar, eVar2, eVar3, z2);
                }
            }
        }
        if (eVar instanceof g0.g) {
            return;
        }
        HashSet<d> hashSet2 = dVarG2.f11355a;
        if (hashSet2 != null && dVarG2.f11357c) {
            for (d dVar8 : hashSet2) {
                e eVar4 = dVar8.f11358d;
                int i12 = i6 + 1;
                boolean zH2 = h(eVar4);
                if (eVar4.x() && zH2) {
                    g0.f.R(eVar4, eVar2, new b());
                }
                d dVar9 = eVar4.H;
                d dVar10 = eVar4.J;
                boolean z9 = (dVar8 == dVar9 && (dVar2 = dVar10.f11360f) != null && dVar2.f11357c) || (dVar8 == dVar10 && (dVar = dVar9.f11360f) != null && dVar.f11357c);
                int i13 = eVar4.f11392o0[0];
                if (i13 != 3 || zH2) {
                    if (!eVar4.x()) {
                        if (dVar8 == dVar9 && dVar10.f11360f == null) {
                            int iD3 = dVar9.d() + iC2;
                            eVar4.F(iD3, eVar4.o() + iD3);
                            J(i12, eVar4, eVar2, z2);
                        } else if (dVar8 == dVar10 && dVar9.f11360f == null) {
                            int iD4 = iC2 - dVar10.d();
                            eVar4.F(iD4 - eVar4.o(), iD4);
                            J(i12, eVar4, eVar2, z2);
                        } else if (z9 && !eVar4.v()) {
                            c0(i12, eVar4, eVar2, z2);
                        }
                    }
                } else if (i13 == 3 && eVar4.f11399v >= 0 && eVar4.f11398u >= 0) {
                    if (eVar4.f0 != 8) {
                        if (eVar4.f11395r == 0) {
                            if (eVar4.V == 0.0f) {
                            }
                        }
                    }
                    if (!eVar4.v() && z9 && !eVar4.v()) {
                        d0(i12, eVar, eVar2, eVar4, z2);
                    }
                }
            }
        }
        eVar.f11387m = true;
    }

    public static boolean K(int i6, Object obj) {
        int arity;
        if (!(obj instanceof mm.a)) {
            return false;
        }
        if (obj instanceof h) {
            arity = ((h) obj).getArity();
        } else if (obj instanceof um.a) {
            arity = 0;
        } else if (obj instanceof um.c) {
            arity = 1;
        } else if (obj instanceof um.e) {
            arity = 2;
        } else if (obj instanceof um.f) {
            arity = 3;
        } else if (obj instanceof um.g) {
            arity = 4;
        } else if (obj instanceof um.h) {
            arity = 5;
        } else if (obj instanceof i) {
            arity = 6;
        } else if (obj instanceof j) {
            arity = 7;
        } else {
            boolean z2 = obj instanceof r.a;
            if (z2) {
                arity = 8;
            } else if (z2) {
                arity = 9;
            } else if (z2) {
                arity = 10;
            } else if (z2) {
                arity = 11;
            } else if (z2) {
                arity = 13;
            } else if (z2) {
                arity = 14;
            } else if (z2) {
                arity = 15;
            } else if (z2) {
                arity = 16;
            } else if (z2) {
                arity = 17;
            } else if (z2) {
                arity = 18;
            } else if (z2) {
                arity = 19;
            } else if (z2) {
                arity = 20;
            } else {
                arity = z2 ? 21 : -1;
            }
        }
        return arity == i6;
    }

    public static boolean L(c4 c4Var) {
        Size size = c4Var.f9311b;
        int width = size.getWidth() / 2;
        int[] iArr = c4Var.f9310a;
        if (width > iArr[0]) {
            return size.getWidth() / 2 < c4Var.f9314e.getWidth() + iArr[0];
        }
        return false;
    }

    public static boolean M(Context context, String str) {
        if (f24092k == null) {
            f24092k = context.getSharedPreferences("security_panel_shared_prefs", 0);
        }
        return f24092k.getBoolean(str, str.equals("com.samsung.android.service.peoplestripe") || str.equals("com.samsung.android.app.clipboardedge"));
    }

    public static final void N(i0 i0Var, Intent intent, Context context, s9.e eVar) {
        int i6;
        k.m(i0Var, "<this>");
        k.m(eVar, "cardActionContext");
        if (intent == null) {
            Log.i("Content", "buildBasicCard: invalid action for " + i0Var.d() + " ");
            return;
        }
        List list = i0Var.f4214k;
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((y) it.next()).f4283a);
        }
        ArrayList arrayList2 = new ArrayList();
        Iterator it2 = arrayList.iterator();
        while (true) {
            i6 = 0;
            if (!it2.hasNext()) {
                break;
            }
            Object next = it2.next();
            if (context.checkSelfPermission((String) next) != 0) {
                arrayList2.add(next);
            }
        }
        if (eVar.d()) {
            intent.addFlags(335544320);
        }
        if (arrayList2.isEmpty()) {
            for (x xVar : i0Var.f4215l) {
                if (!new File(xVar.f4281a).isDirectory() || !Files.list(Paths.get(xVar.f4281a, new String[0])).findAny().isPresent()) {
                    android.support.v4.media.e.y("launchIntent: not exist ", xVar.f4281a, "Content");
                    Toast.makeText(context, xVar.f4282b, 0).show();
                    return;
                }
            }
            g0(context, intent, eVar);
            eVar.b();
            return;
        }
        boolean z2 = context instanceof Activity;
        HoneySystemController honeySystemController = eVar.f22134i;
        if (z2) {
            Object obj = null;
            Activity activity = z2 ? (Activity) context : null;
            if (activity == null) {
                throw new IllegalStateException("Required value was null.".toString());
            }
            for (Object obj2 : arrayList2) {
                String str = (String) obj2;
                k.m(str, "permission");
                if (honeySystemController.shouldShowRequestPermissionRationale(activity, str)) {
                    obj = obj2;
                    break;
                }
            }
            String str2 = (String) obj;
            Log.i("Content", "launchIntent: not granted " + arrayList2 + " showUI " + str2);
            if (str2 != null) {
                o9.c cVar = eVar.f22139n;
                cVar.getClass();
                LogTagBuildersKt.info(cVar, "permissionSettingsDialog");
                ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, 2132018059);
                AlertDialog.Builder builder = new AlertDialog.Builder(contextThemeWrapper);
                builder.setView(R.layout.permission_dialog);
                builder.setNegativeButton(context.getResources().getString(R.string.search_btn_cancel), new o9.a(i6));
                builder.setPositiveButton(context.getResources().getString(R.string.search_menu_settings), new o9.b(i6, cVar, contextThemeWrapper));
                AlertDialog alertDialogCreate = builder.create();
                alertDialogCreate.setCancelable(true);
                alertDialogCreate.show();
                TextView textView = (TextView) alertDialogCreate.findViewById(R.id.permission_message);
                String string = contextThemeWrapper.getString(R.string.search_permission_request_message, android.support.v4.media.e.r("<b>", context.getString(R.string.search_app_name), "</b>"), context.getString(R.string.search_permission_name_photos_and_videos));
                k.l(string, "contextThemeWrapper.getS…and_videos)\n            )");
                textView.setText(Html.fromHtml(string, 0));
                return;
            }
        }
        if (!eVar.d()) {
            honeySystemController.requestPermissions((String[]) arrayList2.toArray(new String[0]), new b2.c(i0Var, eVar, context, intent, 1));
            return;
        }
        Intent intent2 = new Intent(context, (Class<?>) DexSearchPermissionDialogLaunchActivity.class);
        intent2.addFlags(268435456);
        Object systemService = context.getSystemService("display");
        k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
        Display[] displays = ((DisplayManager) systemService).getDisplays("com.samsung.android.hardware.display.category.DESKTOP");
        k.l(displays, "displays");
        int displayId = (displays.length == 0) ^ true ? displays[0].getDisplayId() : 0;
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchDisplayId(displayId);
        Bundle bundle = new Bundle();
        bundle.putStringArray("requirePermissions", (String[]) arrayList2.toArray(new String[0]));
        intent2.putExtras(bundle);
        context.startActivity(intent2, activityOptionsMakeBasic.toBundle());
    }

    public static final List O(Object obj) {
        List listSingletonList = Collections.singletonList(obj);
        k.l(listSingletonList, "singletonList(element)");
        return listSingletonList;
    }

    public static final List P(Object... objArr) {
        k.m(objArr, "elements");
        return objArr.length > 0 ? nm.j.a1(objArr) : o.f18313e;
    }

    public static final ArrayList Q(Object... objArr) {
        return objArr.length == 0 ? new ArrayList() : new ArrayList(new nm.h(objArr, true));
    }

    public static final List U(List list) {
        int size = list.size();
        if (size != 0) {
            return size != 1 ? list : O(list.get(0));
        }
        return o.f18313e;
    }

    public static void V(String str) throws CharConversionException {
        throw new CharConversionException(android.support.v4.media.e.r("Unsupported UCS-4 endianness (", str, ") detected"));
    }

    public static void W(Context context) {
        new z(context).execute(new Void[0]);
    }

    public static void X(InputDevice inputDevice, int i6) {
        Method methodC;
        if (inputDevice == null || (methodC = k9.c.C(InputDevice.class, "hidden_setPointerType", Integer.TYPE)) == null) {
            return;
        }
        k9.c.m0(inputDevice, methodC, Integer.valueOf(i6));
    }

    public static final gn.b Y(mn.a aVar, p pVar) throws IllegalAccessException, InvocationTargetException {
        k.m(aVar, "$this$serializer");
        k.m(pVar, SALogging.Constants.Detail.KEY_TYPE);
        gn.b bVarY = zn.a.Y(aVar, pVar, true);
        if (bVarY != null) {
            return bVarY;
        }
        bn.c cVarA0 = tm.a.a0(pVar);
        k.m(cVarA0, "$this$platformSpecificSerializerNotRegistered");
        throw new gn.g("Serializer for class '" + ((kotlin.jvm.internal.e) cVarA0).b() + "' is not found.\nMark the class as @Serializable or provide the serializer explicitly.");
    }

    public static void Z(Context context, int i6, int i10) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("handler_color", Integer.valueOf(i10));
        contentValues.put("handler_color_index", Integer.valueOf(i6));
        context.getContentResolver().insert(EdgeSettingProvider.f8073n, contentValues);
    }

    public static final List a(ArrayList arrayList, um.f fVar) {
        return (List) BuildersKt.runBlocking(Dispatchers.getIO(), new l0(arrayList, fVar, null));
    }

    public static final void a0(wb.c cVar, int i6) {
        k.m(cVar, "button");
        cVar.setMaxLines(cVar.getMaxLines() * cVar.getLineHeight() > i6 ? i6 / cVar.getLineHeight() : cVar.getMaxLines());
    }

    public static final void b(Set set, od.a aVar, int i6) {
        k.m(set, "<this>");
        if (aVar != null && set.size() < i6) {
            set.add(aVar);
        }
    }

    public static final void b0(View view, boolean z2, float f10) {
        if (z2) {
            view.setTranslationY(f10);
        } else {
            view.setTranslationX(f10);
        }
    }

    public static final ArrayList c(Object... objArr) {
        return objArr.length == 0 ? new ArrayList() : new ArrayList(new nm.h(objArr, true));
    }

    public static void c0(int i6, e eVar, androidx.constraintlayout.widget.e eVar2, boolean z2) {
        float f10 = eVar.f11369c0;
        d dVar = eVar.H;
        int iC = dVar.f11360f.c();
        d dVar2 = eVar.J;
        int iC2 = dVar2.f11360f.c();
        int iD = dVar.d() + iC;
        int iD2 = iC2 - dVar2.d();
        if (iC == iC2) {
            f10 = 0.5f;
        } else {
            iC = iD;
            iC2 = iD2;
        }
        int iO = eVar.o();
        int i10 = (iC2 - iC) - iO;
        if (iC > iC2) {
            i10 = (iC - iC2) - iO;
        }
        int i11 = ((int) (i10 > 0 ? (f10 * i10) + 0.5f : f10 * i10)) + iC;
        int i12 = i11 + iO;
        if (iC > iC2) {
            i12 = i11 - iO;
        }
        eVar.F(i11, i12);
        J(i6 + 1, eVar, eVar2, z2);
    }

    public static Collection d(List list) {
        if (!(list instanceof vm.a) || (list instanceof vm.b)) {
            return list;
        }
        i0(list, "kotlin.collections.MutableCollection");
        throw null;
    }

    public static void d0(int i6, e eVar, androidx.constraintlayout.widget.e eVar2, e eVar3, boolean z2) {
        float f10 = eVar3.f11369c0;
        d dVar = eVar3.H;
        int iD = dVar.d() + dVar.f11360f.c();
        d dVar2 = eVar3.J;
        int iC = dVar2.f11360f.c() - dVar2.d();
        if (iC >= iD) {
            int iO = eVar3.o();
            if (eVar3.f0 != 8) {
                int i10 = eVar3.f11395r;
                if (i10 == 2) {
                    iO = (int) (eVar3.f11369c0 * 0.5f * (eVar instanceof g0.f ? eVar.o() : eVar.S.o()));
                } else if (i10 == 0) {
                    iO = iC - iD;
                }
                iO = Math.max(eVar3.f11398u, iO);
                int i11 = eVar3.f11399v;
                if (i11 > 0) {
                    iO = Math.min(i11, iO);
                }
            }
            int i12 = iD + ((int) ((f10 * ((iC - iD) - iO)) + 0.5f));
            eVar3.F(i12, iO + i12);
            J(i6 + 1, eVar3, eVar2, z2);
        }
    }

    public static Map e(Map map) {
        if (!(map instanceof vm.a) || (map instanceof vm.d)) {
            return map;
        }
        i0(map, "kotlin.collections.MutableMap");
        throw null;
    }

    public static void e0(int i6, e eVar, androidx.constraintlayout.widget.e eVar2) {
        float f10 = eVar.f11371d0;
        d dVar = eVar.I;
        int iC = dVar.f11360f.c();
        d dVar2 = eVar.K;
        int iC2 = dVar2.f11360f.c();
        int iD = dVar.d() + iC;
        int iD2 = iC2 - dVar2.d();
        if (iC == iC2) {
            f10 = 0.5f;
        } else {
            iC = iD;
            iC2 = iD2;
        }
        int i10 = eVar.i();
        int i11 = (iC2 - iC) - i10;
        if (iC > iC2) {
            i11 = (iC - iC2) - i10;
        }
        int i12 = (int) (i11 > 0 ? (f10 * i11) + 0.5f : f10 * i11);
        int i13 = iC + i12;
        int i14 = i13 + i10;
        if (iC > iC2) {
            i13 = iC - i12;
            i14 = i13 - i10;
        }
        eVar.G(i13, i14);
        q0(i6 + 1, eVar, eVar2);
    }

    public static void f(int i6, Object obj) {
        if (obj == null || K(i6, obj)) {
            return;
        }
        i0(obj, "kotlin.jvm.functions.Function" + i6);
        throw null;
    }

    public static void f0(int i6, e eVar, androidx.constraintlayout.widget.e eVar2, e eVar3) {
        float f10 = eVar3.f11371d0;
        d dVar = eVar3.I;
        int iD = dVar.d() + dVar.f11360f.c();
        d dVar2 = eVar3.K;
        int iC = dVar2.f11360f.c() - dVar2.d();
        if (iC >= iD) {
            int i10 = eVar3.i();
            if (eVar3.f0 != 8) {
                int i11 = eVar3.f11396s;
                if (i11 == 2) {
                    i10 = (int) (f10 * 0.5f * (eVar instanceof g0.f ? eVar.i() : eVar.S.i()));
                } else if (i11 == 0) {
                    i10 = iC - iD;
                }
                i10 = Math.max(eVar3.f11400x, i10);
                int i12 = eVar3.f11401y;
                if (i12 > 0) {
                    i10 = Math.min(i12, i10);
                }
            }
            int i13 = iD + ((int) ((f10 * ((iC - iD) - i10)) + 0.5f));
            eVar3.G(i13, i10 + i13);
            q0(i6 + 1, eVar3, eVar2);
        }
    }

    public static final om.b g(List list) {
        k.m(list, "builder");
        om.b bVar = (om.b) list;
        if (bVar.f19518k != null) {
            throw new IllegalStateException();
        }
        bVar.u();
        bVar.f19517j = true;
        return bVar;
    }

    public static final void g0(Context context, Intent intent, s9.e eVar) {
        z0 z0Var;
        try {
            ActivityOptions activityOptionsV = qh.a.v();
            if (activityOptionsV != null) {
                activityOptionsV.setSplashScreenStyle(0);
            }
            context.startActivity(intent, activityOptionsV != null ? activityOptionsV.toBundle() : null);
            if (!(eVar.f22144s == 4) || (z0Var = eVar.f22145t) == null) {
                return;
            }
            ((r9.j) z0Var).a();
        } catch (ActivityNotFoundException e3) {
            Log.w("CardFactory", "startActivity: no activity " + e3.getMessage());
            Toast.makeText(context, context.getResources().getString(R.string.search_toast_no_apps_available), 0).show();
        }
    }

    public static boolean h(e eVar) {
        int[] iArr = eVar.f11392o0;
        int i6 = iArr[0];
        int i10 = iArr[1];
        e eVar2 = eVar.S;
        g0.f fVar = eVar2 != null ? (g0.f) eVar2 : null;
        if (fVar != null) {
            int i11 = fVar.f11392o0[0];
        }
        if (fVar != null) {
            int i12 = fVar.f11392o0[1];
        }
        boolean z2 = i6 == 1 || eVar.y() || i6 == 2 || (i6 == 3 && eVar.f11395r == 0 && eVar.V == 0.0f && eVar.r(0)) || (i6 == 3 && eVar.f11395r == 1 && eVar.s(0, eVar.o()));
        boolean z3 = i10 == 1 || eVar.z() || i10 == 2 || (i10 == 3 && eVar.f11396s == 0 && eVar.V == 0.0f && eVar.r(1)) || (i10 == 3 && eVar.f11396s == 1 && eVar.s(1, eVar.i()));
        if (eVar.V <= 0.0f || !(z2 || z3)) {
            return z2 && z3;
        }
        return true;
    }

    public static s5.c h0(boolean z2, boolean z3, String str, int i6, um.a aVar, int i10) {
        if ((i10 & 1) != 0) {
            z2 = true;
        }
        if ((i10 & 2) != 0) {
            z3 = false;
        }
        if ((i10 & 8) != 0) {
            str = null;
        }
        if ((i10 & 16) != 0) {
            i6 = -1;
        }
        k.m(aVar, "block");
        s5.c cVar = new s5.c(aVar);
        if (z3) {
            cVar.setDaemon(true);
        }
        if (i6 > 0) {
            cVar.setPriority(i6);
        }
        if (str != null) {
            cVar.setName(str);
        }
        if (z2) {
            cVar.start();
        }
        return cVar;
    }

    public static void i(Object obj, String str) {
        if (obj == null) {
            throw new NullPointerException(str);
        }
    }

    public static void i0(Object obj, String str) {
        ClassCastException classCastException = new ClassCastException(com.honeyspace.ui.common.parser.a.k(obj == null ? "null" : obj.getClass().getName(), " cannot be cast to ", str));
        k.N(a.class.getName(), classCastException);
        throw classCastException;
    }

    public static final void j(AutoCloseable autoCloseable, Throwable th2) throws Exception {
        if (autoCloseable != null) {
            if (th2 == null) {
                autoCloseable.close();
                return;
            }
            try {
                autoCloseable.close();
            } catch (Throwable th3) {
                k9.c.b(th2, th3);
            }
        }
    }

    public static final void j0() {
        throw new ArithmeticException("Count overflow has happened.");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static int k(Context context, Uri uri, File file) {
        IOException e3;
        boolean zL;
        FileNotFoundException e10;
        int i6;
        if (file.isDirectory()) {
            Uri uriO = o(context, uri, file.getName(), "vnd.android.document/directory");
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                return 0;
            }
            int iK = 0;
            for (File file2 : fileArrListFiles) {
                iK += k(context, uriO, file2);
            }
            return iK;
        }
        Uri uriO2 = o(context, uri, file.getName(), null);
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(context.getContentResolver().openOutputStream(uriO2));
            try {
                zL = l(file, bufferedOutputStream);
                try {
                    bufferedOutputStream.close();
                    i6 = zL;
                } catch (FileNotFoundException e11) {
                    e10 = e11;
                    Log.e("Edge.BnRDocStorageAccessHelper", "copyFileToFileUri src[" + file + "], dst[" + uriO2 + "], err : " + e10.toString());
                    i6 = zL;
                } catch (IOException e12) {
                    e3 = e12;
                    Log.e("Edge.BnRDocStorageAccessHelper", e3.getMessage());
                    i6 = zL;
                }
            } catch (Throwable th2) {
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (FileNotFoundException e13) {
            e10 = e13;
            zL = false;
        } catch (IOException e14) {
            e3 = e14;
            zL = false;
        }
        return i6 + 0;
    }

    public static final void k0() {
        throw new ArithmeticException("Index overflow has happened.");
    }

    public static boolean l(File file, BufferedOutputStream bufferedOutputStream) {
        boolean zM = false;
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                try {
                    zM = m(bufferedInputStream, bufferedOutputStream);
                    bufferedOutputStream.close();
                    bufferedInputStream.close();
                } catch (Throwable th2) {
                    try {
                        bufferedOutputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                try {
                    bufferedInputStream.close();
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                }
                throw th4;
            }
        } catch (Exception e3) {
            Log.e("Edge.BnRDocStorageAccessHelper", "cpFileBufferedIO : " + file.getName() + ", err : " + e3.getMessage());
        }
        Log.i("Edge.BnRDocStorageAccessHelper", "cpFileBufferedIO result : " + zM + ", srcFile : " + file.getAbsolutePath() + " " + file.length());
        return zM;
    }

    public static final void l0(Object obj) {
        if (obj instanceof g) {
            throw ((g) obj).f17968e;
        }
    }

    public static boolean m(BufferedInputStream bufferedInputStream, BufferedOutputStream bufferedOutputStream) {
        try {
            byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM];
            long j10 = 0;
            while (true) {
                long j11 = j10;
                do {
                    int i6 = bufferedInputStream.read(bArr);
                    if (i6 == -1) {
                        return true;
                    }
                    bufferedOutputStream.write(bArr, 0, i6);
                    j11 += (long) i6;
                } while (j11 - j10 < QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING);
                j10 = j11;
            }
        } catch (Exception e3) {
            Log.e("Edge.BnRDocStorageAccessHelper", "cpStream : " + e3.toString());
            return false;
        }
    }

    public static final void m0(String str, bn.c cVar) {
        String strQ;
        k.m(cVar, "baseClass");
        String str2 = "in the scope of '" + ((kotlin.jvm.internal.e) cVar).b() + '\'';
        if (str == null) {
            strQ = android.support.v4.media.e.q("Class discriminator was missing and no default polymorphic serializers were registered ", str2);
        } else {
            strQ = "Class '" + str + "' is not registered for polymorphic serialization " + str2 + ".\nMark the base class as 'sealed' or register the serializer explicitly.";
        }
        throw new gn.g(strQ);
    }

    public static final g n(Throwable th2) {
        k.m(th2, "exception");
        return new g(th2);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0026 A[PHI: r2
      0x0026: PHI (r2v1 int) = (r2v0 int), (r2v4 int) binds: [B:6:0x001c, B:10:0x0023] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    /* JADX WARN: Code duplicated, block: B:17:0x003c  */
    /* JADX WARN: Code duplicated, block: B:19:0x0042  */
    /* JADX WARN: Code duplicated, block: B:21:0x0046  */
    /* JADX WARN: Code duplicated, block: B:24:0x0053 A[PHI: r9
      0x0053: PHI (r9v2 long) = (r9v1 long), (r9v5 long) binds: [B:18:0x0040, B:22:0x0050] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:27:0x0064 A[LOOP:0: B:13:0x002f->B:27:0x0064, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:30:0x0062 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:31:0x0062 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:32:0x0062 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x0062 A[SYNTHETIC] */
    public static final m n0(String str) {
        long j10;
        long j11;
        long jDivideUnsigned;
        int iDigit;
        long j12;
        long j13;
        k.m(str, "<this>");
        tm.a.i(10);
        int length = str.length();
        if (length != 0) {
            int i6 = 0;
            char cCharAt = str.charAt(0);
            if (k.o(cCharAt, 48) >= 0) {
                j10 = 10;
                j11 = 0;
                jDivideUnsigned = 512409557603043100L;
                while (i6 < length) {
                    iDigit = Character.digit((int) str.charAt(i6), 10);
                    if (iDigit >= 0) {
                        if (Long.compareUnsigned(j11, jDivideUnsigned) <= 0) {
                            j12 = j11 * j10;
                            j13 = (((long) iDigit) & 4294967295L) + j12;
                            if (Long.compareUnsigned(j13, j12) < 0) {
                                i6++;
                                j11 = j13;
                            }
                        } else if (jDivideUnsigned == 512409557603043100L) {
                            jDivideUnsigned = Long.divideUnsigned(-1L, j10);
                            if (Long.compareUnsigned(j11, jDivideUnsigned) > 0) {
                                j12 = j11 * j10;
                                j13 = (((long) iDigit) & 4294967295L) + j12;
                                if (Long.compareUnsigned(j13, j12) < 0) {
                                    i6++;
                                    j11 = j13;
                                }
                            }
                        }
                    }
                }
                return new m(j11);
            }
            i6 = 1;
            if (length != 1 && cCharAt == '+') {
                j10 = 10;
                j11 = 0;
                jDivideUnsigned = 512409557603043100L;
                while (i6 < length) {
                    iDigit = Character.digit((int) str.charAt(i6), 10);
                    if (iDigit >= 0) {
                        if (Long.compareUnsigned(j11, jDivideUnsigned) <= 0) {
                            j12 = j11 * j10;
                            j13 = (((long) iDigit) & 4294967295L) + j12;
                            if (Long.compareUnsigned(j13, j12) < 0) {
                                i6++;
                                j11 = j13;
                            }
                        } else if (jDivideUnsigned == 512409557603043100L) {
                            jDivideUnsigned = Long.divideUnsigned(-1L, j10);
                            if (Long.compareUnsigned(j11, jDivideUnsigned) > 0) {
                                j12 = j11 * j10;
                                j13 = (((long) iDigit) & 4294967295L) + j12;
                                if (Long.compareUnsigned(j13, j12) < 0) {
                                    i6++;
                                    j11 = j13;
                                }
                            }
                        }
                    }
                }
                return new m(j11);
            }
        }
        return null;
    }

    public static Uri o(Context context, Uri uri, String str, String str2) {
        Uri uriCreateDocument;
        try {
            uriCreateDocument = DocumentsContract.createDocument(context.getContentResolver(), uri, str2, str);
        } catch (FileNotFoundException e3) {
            Log.e("Edge.BnRDocStorageAccessHelper", "createFile err : " + e3.toString());
            uriCreateDocument = null;
        }
        Log.i("Edge.BnRDocStorageAccessHelper", "createFile : " + str + ", Document Uri : " + uri + ", Created directory Uri : " + uriCreateDocument);
        return uriCreateDocument;
    }

    public static /* synthetic */ void o0(gc.a aVar, fc.i iVar, int i6, int i10, int i11) {
        if ((i11 & 4) != 0) {
            i10 = -1;
        }
        ((dc.m) aVar).p(iVar, i6, i10, (i11 & 8) != 0 ? ContainerType.ITEM_GROUP : null);
    }

    public static bk.a p() {
        if (f24088e == null) {
            f24088e = new bk.a(11);
        }
        return f24088e;
    }

    public static void p0(gc.a aVar, fc.i iVar, int i6, int i10, DisplayType displayType) {
        ContainerType containerType = ContainerType.ITEM_GROUP;
        dc.m mVar = (dc.m) aVar;
        mVar.getClass();
        k.m(displayType, "displayType");
        k.m(containerType, "containerType");
        int id2 = iVar.b().getId();
        HoneyDataSource honeyDataSource = mVar.f8710i;
        ItemData honeyData = honeyDataSource.getHoneyData(id2);
        if (honeyData == null) {
            return;
        }
        if (displayType == DisplayType.COVER) {
            MultiDisplayPosition multiDisplayPosition = honeyData.getMultiDisplayPosition();
            if (multiDisplayPosition != null) {
                multiDisplayPosition.setContainerType(containerType);
            }
            MultiDisplayPosition multiDisplayPosition2 = honeyData.getMultiDisplayPosition();
            if (multiDisplayPosition2 != null) {
                multiDisplayPosition2.setContainerId(i6);
            }
            MultiDisplayPosition multiDisplayPosition3 = honeyData.getMultiDisplayPosition();
            if (multiDisplayPosition3 != null) {
                multiDisplayPosition3.setRank(i10);
            }
        } else {
            honeyData.setContainerType(containerType);
            honeyData.setContainerId(i6);
            honeyData.setRank(i10);
        }
        honeyDataSource.updateItem(honeyData);
    }

    public static String q(Context context, Uri uri) {
        String strH = "";
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamOpenInputStream);
                try {
                    strH = H(bufferedInputStream);
                    bufferedInputStream.close();
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                    }
                    Log.i("Edge.BnRDocStorageAccessHelper", "getDataFromUri result : " + strH + " srcUri : " + uri);
                    return strH;
                } catch (Throwable th2) {
                    try {
                        bufferedInputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                if (inputStreamOpenInputStream != null) {
                    try {
                        inputStreamOpenInputStream.close();
                    } catch (Throwable th5) {
                        th4.addSuppressed(th5);
                    }
                }
                throw th4;
            }
        } catch (Exception e3) {
            Log.e("Edge.BnRDocStorageAccessHelper", "getDataFromUri : " + uri + ", err : " + e3.toString());
        }
    }

    public static void q0(int i6, e eVar, androidx.constraintlayout.widget.e eVar2) {
        d dVar;
        d dVar2;
        d dVar3;
        d dVar4;
        d dVar5;
        if (eVar.f11389n) {
            return;
        }
        if (!(eVar instanceof g0.f) && eVar.x() && h(eVar)) {
            g0.f.R(eVar, eVar2, new b());
        }
        d dVarG = eVar.g(g0.c.TOP);
        d dVarG2 = eVar.g(g0.c.BOTTOM);
        int iC = dVarG.c();
        int iC2 = dVarG2.c();
        HashSet<d> hashSet = dVarG.f11355a;
        if (hashSet != null && dVarG.f11357c) {
            for (d dVar6 : hashSet) {
                e eVar3 = dVar6.f11358d;
                int i10 = i6 + 1;
                boolean zH = h(eVar3);
                if (eVar3.x() && zH) {
                    g0.f.R(eVar3, eVar2, new b());
                }
                d dVar7 = eVar3.I;
                d dVar8 = eVar3.K;
                boolean z2 = (dVar6 == dVar7 && (dVar5 = dVar8.f11360f) != null && dVar5.f11357c) || (dVar6 == dVar8 && (dVar4 = dVar7.f11360f) != null && dVar4.f11357c);
                int i11 = eVar3.f11392o0[1];
                if (i11 != 3 || zH) {
                    if (!eVar3.x()) {
                        if (dVar6 == dVar7 && dVar8.f11360f == null) {
                            int iD = dVar7.d() + iC;
                            eVar3.G(iD, eVar3.i() + iD);
                            q0(i10, eVar3, eVar2);
                        } else if (dVar6 == dVar8 && dVar7.f11360f == null) {
                            int iD2 = iC - dVar8.d();
                            eVar3.G(iD2 - eVar3.i(), iD2);
                            q0(i10, eVar3, eVar2);
                        } else if (z2 && !eVar3.w()) {
                            e0(i10, eVar3, eVar2);
                        }
                    }
                } else if (i11 == 3 && eVar3.f11401y >= 0 && eVar3.f11400x >= 0 && (eVar3.f0 == 8 || (eVar3.f11396s == 0 && eVar3.V == 0.0f))) {
                    if (!eVar3.w() && z2 && !eVar3.w()) {
                        f0(i10, eVar, eVar2, eVar3);
                    }
                }
            }
        }
        if (eVar instanceof g0.g) {
            return;
        }
        HashSet<d> hashSet2 = dVarG2.f11355a;
        if (hashSet2 != null && dVarG2.f11357c) {
            for (d dVar9 : hashSet2) {
                e eVar4 = dVar9.f11358d;
                int i12 = i6 + 1;
                boolean zH2 = h(eVar4);
                if (eVar4.x() && zH2) {
                    g0.f.R(eVar4, eVar2, new b());
                }
                d dVar10 = eVar4.I;
                d dVar11 = eVar4.K;
                boolean z3 = (dVar9 == dVar10 && (dVar3 = dVar11.f11360f) != null && dVar3.f11357c) || (dVar9 == dVar11 && (dVar2 = dVar10.f11360f) != null && dVar2.f11357c);
                int i13 = eVar4.f11392o0[1];
                if (i13 != 3 || zH2) {
                    if (!eVar4.x()) {
                        if (dVar9 == dVar10 && dVar11.f11360f == null) {
                            int iD3 = dVar10.d() + iC2;
                            eVar4.G(iD3, eVar4.i() + iD3);
                            q0(i12, eVar4, eVar2);
                        } else if (dVar9 == dVar11 && dVar10.f11360f == null) {
                            int iD4 = iC2 - dVar11.d();
                            eVar4.G(iD4 - eVar4.i(), iD4);
                            q0(i12, eVar4, eVar2);
                        } else if (z3 && !eVar4.w()) {
                            e0(i12, eVar4, eVar2);
                        }
                    }
                } else if (i13 == 3 && eVar4.f11401y >= 0 && eVar4.f11400x >= 0) {
                    if (eVar4.f0 != 8) {
                        if (eVar4.f11396s == 0) {
                            if (eVar4.V == 0.0f) {
                            }
                        }
                    }
                    if (!eVar4.w() && z3 && !eVar4.w()) {
                        f0(i12, eVar, eVar2, eVar4);
                    }
                }
            }
        }
        d dVarG3 = eVar.g(g0.c.BASELINE);
        if (dVarG3.f11355a != null && dVarG3.f11357c) {
            int iC3 = dVarG3.c();
            for (d dVar12 : dVarG3.f11355a) {
                e eVar5 = dVar12.f11358d;
                int i14 = i6 + 1;
                boolean zH3 = h(eVar5);
                if (eVar5.x() && zH3) {
                    g0.f.R(eVar5, eVar2, new b());
                }
                if (eVar5.f11392o0[1] != 3 || zH3) {
                    if (!eVar5.x() && dVar12 == (dVar = eVar5.L)) {
                        int iD5 = dVar12.d() + iC3;
                        if (eVar5.E) {
                            int i15 = iD5 - eVar5.Z;
                            int i16 = eVar5.U + i15;
                            eVar5.Y = i15;
                            eVar5.I.i(i15);
                            eVar5.K.i(i16);
                            dVar.i(iD5);
                            eVar5.f11385l = true;
                        }
                        q0(i14, eVar5, eVar2);
                    }
                }
            }
        }
        eVar.f11389n = true;
    }

    public static int r(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8073n, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    int i6 = cursorQuery.getInt(0);
                    cursorQuery.close();
                    return i6;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        return 0;
    }

    public static void r0(Context context, t2.c cVar, t2.d dVar) {
        Context applicationContext = context.getApplicationContext();
        String packageName = applicationContext.getPackageName();
        int i6 = 3;
        cVar.execute(new t2.a(new t2.b(applicationContext.getAssets(), cVar, dVar, new File(new File("/data/misc/profiles/cur/0", packageName), "primary.prof"), new File(new File("/data/misc/profiles/ref", packageName), "primary.prof")), i6, Integer.valueOf(Build.VERSION.SDK_INT), 0));
    }

    public static int s(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8074o, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    int i6 = cursorQuery.getInt(0);
                    cursorQuery.close();
                    return i6;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0050  */
    /* JADX WARN: Code duplicated, block: B:29:0x0055  */
    /* JADX WARN: Code duplicated, block: B:31:0x005a  */
    public static void s0(String str, String str2) throws Exception {
        FileOutputStream fileOutputStream;
        BufferedOutputStream bufferedOutputStream;
        File file = new File(str);
        if (!file.isFile() && !file.isDirectory()) {
            throw new Exception("not found");
        }
        ZipOutputStream zipOutputStream = null;
        try {
            fileOutputStream = new FileOutputStream(str2);
            try {
                BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(fileOutputStream);
                try {
                    ZipOutputStream zipOutputStream2 = new ZipOutputStream(bufferedOutputStream2);
                    try {
                        zipOutputStream2.setLevel(8);
                        t0(file, zipOutputStream2);
                        zipOutputStream2.finish();
                        zipOutputStream2.close();
                        bufferedOutputStream2.close();
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        bufferedOutputStream = bufferedOutputStream2;
                        th = th2;
                        zipOutputStream = zipOutputStream2;
                        if (zipOutputStream != null) {
                            zipOutputStream.close();
                        }
                        if (bufferedOutputStream != null) {
                            bufferedOutputStream.close();
                        }
                        if (fileOutputStream != null) {
                            fileOutputStream.close();
                        }
                        throw th;
                    }
                } catch (Throwable th3) {
                    bufferedOutputStream = bufferedOutputStream2;
                    th = th3;
                }
            } catch (Throwable th4) {
                th = th4;
                bufferedOutputStream = null;
                if (zipOutputStream != null) {
                    zipOutputStream.close();
                }
                if (bufferedOutputStream != null) {
                    bufferedOutputStream.close();
                }
                if (fileOutputStream != null) {
                    fileOutputStream.close();
                }
                throw th;
            }
        } catch (Throwable th5) {
            th = th5;
            fileOutputStream = null;
        }
    }

    public static boolean t(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8070k, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    boolean z2 = cursorQuery.getInt(0) != 0;
                    cursorQuery.close();
                    return z2;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        return false;
    }

    public static void t0(File file, ZipOutputStream zipOutputStream) throws Throwable {
        BufferedInputStream bufferedInputStream;
        if (file.isDirectory()) {
            if (file.getName().equalsIgnoreCase(".metadata")) {
                return;
            }
            for (File file2 : file.listFiles()) {
                t0(file2, zipOutputStream);
            }
            return;
        }
        try {
            String path = file.getPath();
            Log.d(bm.a.f3905a, path);
            StringTokenizer stringTokenizer = new StringTokenizer(path, "/");
            int iCountTokens = stringTokenizer.countTokens();
            String string = stringTokenizer.toString();
            while (iCountTokens != 0) {
                iCountTokens--;
                string = stringTokenizer.nextToken();
            }
            bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                ZipEntry zipEntry = new ZipEntry(string);
                zipEntry.setTime(file.lastModified());
                zipOutputStream.putNextEntry(zipEntry);
                byte[] bArr = new byte[ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION];
                while (true) {
                    int i6 = bufferedInputStream.read(bArr, 0, ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
                    if (i6 == -1) {
                        zipOutputStream.closeEntry();
                        bufferedInputStream.close();
                        return;
                    }
                    zipOutputStream.write(bArr, 0, i6);
                }
            } catch (Throwable th2) {
                th = th2;
                if (bufferedInputStream != null) {
                    bufferedInputStream.close();
                }
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            bufferedInputStream = null;
        }
    }

    public static float u(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8067h, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    float f10 = cursorQuery.getFloat(0);
                    cursorQuery.close();
                    return f10;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery == null) {
            return 0.0f;
        }
        cursorQuery.close();
        return 0.0f;
    }

    public static float v(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8068i, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    float f10 = cursorQuery.getFloat(0);
                    cursorQuery.close();
                    return f10;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery == null) {
            return 0.0f;
        }
        cursorQuery.close();
        return 0.0f;
    }

    public static float w(Context context, String str) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8075p, null, null, new String[]{str}, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    float f10 = cursorQuery.getFloat(0);
                    cursorQuery.close();
                    return f10;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery == null) {
            return 0.0f;
        }
        cursorQuery.close();
        return 0.0f;
    }

    public static int x(Context context) {
        Cursor cursorQuery = context.getContentResolver().query(EdgeSettingProvider.f8076q, null, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() != 0 && cursorQuery.moveToFirst()) {
                    int i6 = cursorQuery.getInt(0);
                    cursorQuery.close();
                    return i6;
                }
            } catch (Throwable th2) {
                try {
                    cursorQuery.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        return 0;
    }

    public static int y(c4 c4Var) {
        int paddingTop;
        int iconSize;
        IconView iconView = c4Var.f9314e;
        boolean horizontalStyle = iconView.getHorizontalStyle();
        int[] iArr = c4Var.f9310a;
        if (horizontalStyle) {
            paddingTop = iconView.getIconStyle().getIconSize() + iArr[1];
            iconSize = (iconView.getHeight() - iconView.getIconStyle().getIconSize()) / 2;
        } else {
            paddingTop = iconView.getPaddingTop() + iArr[1];
            iconSize = iconView.getIconStyle().getIconSize();
        }
        return iconSize + paddingTop;
    }

    public static int z(c4 c4Var) {
        return (c4Var.f9314e.getIconStyle().getIconSize() / 2) + A(c4Var);
    }

    public abstract void S(Throwable th2);

    public abstract void T(h0 h0Var);
}
