package com.android.thememanager.widget.viewmodel;

import android.text.TextUtils;
import android.util.Log;
import com.android.thememanager.basemodule.resource.ResourceHelper;
import com.android.thememanager.basemodule.ui.vm.ResponseException;
import com.android.thememanager.basemodule.ui.vm.ViewModelExtKt;
import com.android.thememanager.basemodule.utils.device.g;
import com.android.thememanager.basemodule.utils.j0;
import com.android.thememanager.widget.WidgetManager;
import com.android.thememanager.widget.WidgetSpace;
import com.android.thememanager.widget.m;
import com.miui.maml.folme.AnimatedProperty;
import com.miui.miapm.block.core.MethodRecorder;
import he.k;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.f0;
import kotlin.jvm.internal.u;
import kotlin.text.v;
import kotlin.z1;
import o3.i;
import ra.l;

/* JADX INFO: loaded from: classes5.dex */
public final class WidgetHistoryViewModel extends com.android.thememanager.basemodule.ui.vm.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @k
    public static final a f64914f = new a(null);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    @k
    public static final String f64915g = "tab_widget";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    @k
    public static final String f64916h = "/system/media/theme/default/maml/maml_leica/";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @k
    private static final String f64917i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    @k
    private static final String f64918j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @k
    public static final String f64919k = "dark";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @k
    private final com.android.thememanager.basemodule.ui.vm.d<List<m>> f64920e = new com.android.thememanager.basemodule.ui.vm.d<>();

    public static final class a {
        public /* synthetic */ a(u uVar) {
            this();
        }

        @k
        public final String a() {
            MethodRecorder.i(13823);
            String str = WidgetHistoryViewModel.f64917i;
            MethodRecorder.o(13823);
            return str;
        }

        @k
        public final String b() {
            MethodRecorder.i(13824);
            String str = WidgetHistoryViewModel.f64918j;
            MethodRecorder.o(13824);
            return str;
        }

        private a() {
        }
    }

    static {
        String str = com.android.thememanager.basemodule.resource.constants.b.f40938p;
        f64917i = str + "leica/";
        f64918j = str + "leica/temp/";
    }

    private final boolean A(File file, File[] fileArr) {
        MethodRecorder.i(13811);
        boolean z10 = true;
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                MethodRecorder.o(13811);
                return true;
            }
            if (fileArrListFiles.length == fileArr.length) {
                z10 = false;
            }
        }
        MethodRecorder.o(13811);
        return z10;
    }

    private final boolean B(File file) {
        MethodRecorder.i(13810);
        File[] fileArrListFiles = new File(f64917i).listFiles();
        if (fileArrListFiles == null) {
            MethodRecorder.o(13810);
            return false;
        }
        File[] fileArrListFiles2 = file.listFiles();
        if (fileArrListFiles2 == null) {
            MethodRecorder.o(13810);
            return false;
        }
        boolean z10 = fileArrListFiles2.length != fileArrListFiles.length - 1;
        MethodRecorder.o(13810);
        return z10;
    }

    private final List<m> C() {
        MethodRecorder.i(13814);
        ArrayList arrayList = new ArrayList();
        File file = new File(f64917i);
        if (!file.exists()) {
            MethodRecorder.o(13814);
            return arrayList;
        }
        if (!file.isDirectory()) {
            MethodRecorder.o(13814);
            return arrayList;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            MethodRecorder.o(13814);
            return arrayList;
        }
        try {
            for (File file2 : fileArrListFiles) {
                String absolutePath = file2.getAbsolutePath();
                String str = File.separator;
                if (!f0.g(absolutePath + str, f64918j)) {
                    com.android.thememanager.basemodule.unzip.a aVar = new com.android.thememanager.basemodule.unzip.a(new File(file2.getAbsolutePath() + str + com.android.thememanager.basemodule.resource.constants.c.Ok));
                    m mVar = new m("");
                    mVar.f64863k = 2;
                    mVar.f64854b = aVar.g();
                    String name = file2.getName();
                    f0.o(name, "getName(...)");
                    int iY = y(name);
                    mVar.f64862j = iY;
                    mVar.f64864l = WidgetSpace.Companion.a(iY);
                    mVar.f64858f = f64916h + file2.getName() + ".mtz";
                    mVar.f64855c = (String) j0.t(aVar.i(), j0.c());
                    File file3 = new File(file2.getAbsolutePath() + str + "preview/");
                    if (file3.exists() && file3.isDirectory()) {
                        File[] fileArrListFiles2 = file3.listFiles();
                        if (fileArrListFiles2 == null) {
                            MethodRecorder.o(13814);
                            return arrayList;
                        }
                        for (File file4 : fileArrListFiles2) {
                            String strT = i.t(file4.getName());
                            f0.m(strT);
                            if (v.S1(strT, "dark", true)) {
                                mVar.f64859g = file4.getAbsolutePath();
                            } else {
                                mVar.f64860h = file4.getAbsolutePath();
                            }
                        }
                    }
                    if (!TextUtils.isEmpty(mVar.f64854b)) {
                        arrayList.add(mVar);
                    }
                }
            }
        } catch (Exception e10) {
            Log.e("tab_widget", "load leica widget error", e10);
        }
        MethodRecorder.o(13814);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final z1 E(WidgetHistoryViewModel widgetHistoryViewModel) {
        MethodRecorder.i(13815);
        widgetHistoryViewModel.m();
        z1 z1Var = z1.f136936a;
        MethodRecorder.o(13815);
        return z1Var;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final z1 F(WidgetHistoryViewModel widgetHistoryViewModel, ResponseException it) {
        MethodRecorder.i(13816);
        f0.p(it, "it");
        l7.a.t("tab_widget", "error: " + it.getMessage(), new Object[0]);
        widgetHistoryViewModel.l();
        z1 z1Var = z1.f136936a;
        MethodRecorder.o(13816);
        return z1Var;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<m> v() {
        MethodRecorder.i(13808);
        com.android.thememanager.widget.room.c cVar = com.android.thememanager.widget.room.c.f64884a;
        if (cVar.a().b() == 0) {
            l7.a.t("tab_widget", "loadWidgetFromRoom is empty", new Object[0]);
            ArrayList arrayList = new ArrayList();
            MethodRecorder.o(13808);
            return arrayList;
        }
        List<m> listE = cVar.a().e();
        f0.o(listE, "queryAllWidgets(...)");
        MethodRecorder.o(13808);
        return listE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<m> w() throws Throwable {
        MethodRecorder.i(13809);
        if (!g.h()) {
            l7.a.i("tab_widget", "not leica pre-cust device", new Object[0]);
            ArrayList arrayList = new ArrayList();
            MethodRecorder.o(13809);
            return arrayList;
        }
        if (!WidgetManager.f64714n.a().S()) {
            l7.a.i("tab_widget", "minus not support pre-cust widget", new Object[0]);
            ArrayList arrayList2 = new ArrayList();
            MethodRecorder.o(13809);
            return arrayList2;
        }
        if (z()) {
            l7.a.i("tab_widget", "leica dir files is empty", new Object[0]);
            ArrayList arrayList3 = new ArrayList();
            MethodRecorder.o(13809);
            return arrayList3;
        }
        File[] fileArrListFiles = new File(f64916h).listFiles();
        if (fileArrListFiles == null) {
            ArrayList arrayList4 = new ArrayList();
            MethodRecorder.o(13809);
            return arrayList4;
        }
        File file = new File(f64918j);
        if (A(file, fileArrListFiles)) {
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    i.h(file2.getAbsolutePath(), f64918j + file2.getName());
                }
            }
        }
        if (B(file)) {
            File[] fileArrListFiles2 = file.listFiles();
            if (fileArrListFiles2 == null) {
                ArrayList arrayList5 = new ArrayList();
                MethodRecorder.o(13809);
                return arrayList5;
            }
            for (File file3 : fileArrListFiles2) {
                String absolutePath = file3.getAbsolutePath();
                String str = f64917i + i.t(file3.getName()) + File.separator;
                i.E(str);
                ResourceHelper.K0(absolutePath, str, null);
            }
        }
        List<m> listC = C();
        MethodRecorder.o(13809);
        return listC;
    }

    private final int y(String str) {
        int i10;
        int i11;
        int style;
        MethodRecorder.i(13813);
        if (TextUtils.isEmpty(str)) {
            int style2 = WidgetSpace.GROUP.getStyle();
            MethodRecorder.o(13813);
            return style2;
        }
        Iterator it = v.g5(str, new String[]{"_"}, false, 0, 6, null).iterator();
        while (true) {
            i10 = 0;
            if (!it.hasNext()) {
                i11 = 0;
                break;
            }
            List listG5 = v.g5((String) it.next(), new String[]{AnimatedProperty.PROPERTY_NAME_X}, false, 0, 6, null);
            if (listG5.size() == 2) {
                i10 = Integer.parseInt((String) listG5.get(0));
                i11 = Integer.parseInt((String) listG5.get(1));
                break;
            }
        }
        if (i10 == 0 && i11 == 0) {
            style = WidgetSpace.GROUP.getStyle();
        } else if (i10 == 2 && i11 == 2) {
            style = WidgetSpace.SPACE_2X2.getStyle();
        } else if (i10 == 4 && i11 == 2) {
            style = WidgetSpace.SPACE_4X2.getStyle();
        } else if (i10 == 4 && i11 == 1) {
            style = WidgetSpace.SPACE_4X1.getStyle();
        } else if (i10 == 4 && i11 == 4) {
            style = WidgetSpace.SPACE_4X4.getStyle();
        } else if (i10 == 1 && i11 == 2) {
            style = WidgetSpace.SPACE_1X2.getStyle();
        } else if (i10 == 2 && i11 == 1) {
            style = WidgetSpace.SPACE_2X1.getStyle();
        } else {
            style = (i10 == 2 && i11 == 3) ? WidgetSpace.SPACE_2X3.getStyle() : WidgetSpace.GROUP.getStyle();
        }
        MethodRecorder.o(13813);
        return style;
    }

    private final boolean z() {
        MethodRecorder.i(13812);
        File file = new File(f64916h);
        boolean z10 = true;
        if (!file.exists()) {
            MethodRecorder.o(13812);
            return true;
        }
        if (!file.isDirectory()) {
            MethodRecorder.o(13812);
            return true;
        }
        String[] list = file.list();
        if (list != null && list.length != 0) {
            z10 = false;
        }
        MethodRecorder.o(13812);
        return z10;
    }

    public final void D() {
        MethodRecorder.i(13807);
        ViewModelExtKt.c(this, new WidgetHistoryViewModel$loadLocalWidget$1(this, null), new ra.a() { // from class: com.android.thememanager.widget.viewmodel.d
            @Override // ra.a
            public final Object invoke() {
                return WidgetHistoryViewModel.E(this.f64926a);
            }
        }, new l() { // from class: com.android.thememanager.widget.viewmodel.e
            @Override // ra.l
            public final Object invoke(Object obj) {
                return WidgetHistoryViewModel.F(this.f64927a, (ResponseException) obj);
            }
        });
        MethodRecorder.o(13807);
    }

    @k
    public final com.android.thememanager.basemodule.ui.vm.d<List<m>> x() {
        MethodRecorder.i(13806);
        com.android.thememanager.basemodule.ui.vm.d<List<m>> dVar = this.f64920e;
        MethodRecorder.o(13806);
        return dVar;
    }
}
