package com.android.thememanager.widget.viewmodel;

import android.text.TextUtils;
import android.util.Log;
import com.android.thememanager.basemodule.utils.LocaleUtils;
import com.android.thememanager.basemodule.utils.device.h;
import com.android.thememanager.widget.o;
import com.android.thememanager.widget.room.j;
import com.android.thememanager.widget.s;
import com.android.thememanager.widget.v;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;
import mg.l;
import z3.i;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes8.dex */
public final class g extends com.android.thememanager.basemodule.ui.vm.b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @l
    public static final a f86317m = new a(null);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @l
    public static final String f86318n = "tab_widget";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    @l
    public static final String f86319o = "/system/media/theme/default/maml/maml_leica/";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    @l
    private static final String f86320p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    @l
    private static final String f86321q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    @l
    public static final String f86322r = "dark";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    @l
    private final com.android.thememanager.basemodule.ui.vm.g<List<o>> f86323l = new com.android.thememanager.basemodule.ui.vm.g<>();

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class a {
        public /* synthetic */ a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        @l
        public final String a() {
            MethodRecorder.i(21549);
            String str = g.f86320p;
            MethodRecorder.o(21549);
            return str;
        }

        @l
        public final String b() {
            MethodRecorder.i(21550);
            String str = g.f86321q;
            MethodRecorder.o(21550);
            return str;
        }

        private a() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.widget.viewmodel.WidgetHistoryViewModel$loadLocalWidget$1", f = "WidgetHistoryViewModel.kt", i = {0, 1}, l = {48, 49}, m = "invokeSuspend", n = {"$this$requestDataWithIO", "localPreCustResult"}, s = {"L$0", "L$0"})
    @SourceDebugExtension({"SMAP\nWidgetHistoryViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WidgetHistoryViewModel.kt\ncom/android/thememanager/widget/viewmodel/WidgetHistoryViewModel$loadLocalWidget$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,271:1\n1053#2:272\n*S KotlinDebug\n*F\n+ 1 WidgetHistoryViewModel.kt\ncom/android/thememanager/widget/viewmodel/WidgetHistoryViewModel$loadLocalWidget$1\n*L\n56#1:272\n*E\n"})
    static final class b extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        @SourceDebugExtension({"SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 WidgetHistoryViewModel.kt\ncom/android/thememanager/widget/viewmodel/WidgetHistoryViewModel$loadLocalWidget$1\n*L\n1#1,102:1\n57#2,13:103\n*E\n"})
        public static final class a<T> implements Comparator {
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t10, T t11) {
                int i10;
                MethodRecorder.i(21562);
                o oVar = (o) t10;
                int i11 = oVar.f86232l;
                v.a aVar = v.Companion;
                v vVar = v.SPACE_2X2;
                int i12 = 2;
                if (i11 == aVar.a(vVar.getStyle()) || oVar.f86232l == aVar.a(v.SPACE_4X4.getStyle())) {
                    i10 = 2;
                } else if (oVar.f86232l == aVar.a(v.SPACE_2X1.getStyle())) {
                    i10 = 1;
                } else {
                    i10 = oVar.f86232l == aVar.a(v.SPACE_4X2.getStyle()) ? 3 : 4;
                }
                Integer numValueOf = Integer.valueOf(i10);
                o oVar2 = (o) t11;
                if (oVar2.f86232l != aVar.a(vVar.getStyle()) && oVar2.f86232l != aVar.a(v.SPACE_4X4.getStyle())) {
                    if (oVar2.f86232l == aVar.a(v.SPACE_2X1.getStyle())) {
                        i12 = 1;
                    } else {
                        i12 = oVar2.f86232l == aVar.a(v.SPACE_4X2.getStyle()) ? 3 : 4;
                    }
                }
                int iCompareValues = ComparisonsKt.compareValues(numValueOf, Integer.valueOf(i12));
                MethodRecorder.o(21562);
                return iCompareValues;
            }
        }

        /* JADX INFO: renamed from: com.android.thememanager.widget.viewmodel.g$b$b, reason: collision with other inner class name */
        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        @DebugMetadata(c = "com.android.thememanager.widget.viewmodel.WidgetHistoryViewModel$loadLocalWidget$1$localDbResult$1", f = "WidgetHistoryViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class C0593b extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<o>>, Object> {
            int label;
            final /* synthetic */ g this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C0593b(g gVar, Continuation<? super C0593b> continuation) {
                super(2, continuation);
                this.this$0 = gVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                MethodRecorder.i(21547);
                C0593b c0593b = new C0593b(this.this$0, continuation);
                MethodRecorder.o(21547);
                return c0593b;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                MethodRecorder.i(21546);
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(21546);
                    throw illegalStateException;
                }
                ResultKt.throwOnFailure(obj);
                List listD = this.this$0.D();
                MethodRecorder.o(21546);
                return listD;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<o>> continuation) {
                MethodRecorder.i(21548);
                Object objInvokeSuspend = ((C0593b) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                MethodRecorder.o(21548);
                return objInvokeSuspend;
            }
        }

        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        @DebugMetadata(c = "com.android.thememanager.widget.viewmodel.WidgetHistoryViewModel$loadLocalWidget$1$localPreCustResult$1", f = "WidgetHistoryViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        static final class c extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends o>>, Object> {
            int label;
            final /* synthetic */ g this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            c(g gVar, Continuation<? super c> continuation) {
                super(2, continuation);
                this.this$0 = gVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                MethodRecorder.i(21541);
                c cVar = new c(this.this$0, continuation);
                MethodRecorder.o(21541);
                return cVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws Throwable {
                MethodRecorder.i(21540);
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(21540);
                    throw illegalStateException;
                }
                ResultKt.throwOnFailure(obj);
                List listE = this.this$0.E();
                MethodRecorder.o(21540);
                return listE;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends o>> continuation) throws Throwable {
                MethodRecorder.i(21542);
                Object objInvokeSuspend = ((c) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                MethodRecorder.o(21542);
                return objInvokeSuspend;
            }
        }

        b(Continuation<? super b> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(21538);
            b bVar = g.this.new b(continuation);
            bVar.L$0 = obj;
            MethodRecorder.o(21538);
            return bVar;
        }

        /* JADX WARN: Code duplicated, block: B:25:0x008b  */
        /* JADX WARN: Code duplicated, block: B:27:0x0099  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            CoroutineScope coroutineScope;
            List list;
            List list2;
            ArrayList arrayList;
            MethodRecorder.i(21537);
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 == 1) {
                    CoroutineScope coroutineScope2 = (CoroutineScope) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    coroutineScope = coroutineScope2;
                } else {
                    if (i10 != 2) {
                        IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        MethodRecorder.o(21537);
                        throw illegalStateException;
                    }
                    list = (List) this.L$0;
                    ResultKt.throwOnFailure(obj);
                }
                list2 = (List) obj;
                if (list2.isEmpty() || !list.isEmpty()) {
                    arrayList = new ArrayList();
                    if (!list.isEmpty()) {
                        arrayList.addAll(CollectionsKt.sortedWith(list, new a()));
                    }
                    arrayList.addAll(list2);
                    g.this.F().o(arrayList);
                } else {
                    g.this.u();
                }
                Unit unit = Unit.INSTANCE;
                MethodRecorder.o(21537);
                return unit;
            }
            ResultKt.throwOnFailure(obj);
            CoroutineScope coroutineScope3 = (CoroutineScope) this.L$0;
            Deferred deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope3, null, null, new c(g.this, null), 3, null);
            this.L$0 = coroutineScope3;
            this.label = 1;
            obj = deferredAsync$default.await(this);
            if (obj == coroutine_suspended) {
                MethodRecorder.o(21537);
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope3;
            List list3 = (List) obj;
            Deferred deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new C0593b(g.this, null), 3, null);
            this.L$0 = list3;
            this.label = 2;
            Object objAwait = deferredAsync$default2.await(this);
            if (objAwait == coroutine_suspended) {
                MethodRecorder.o(21537);
                return coroutine_suspended;
            }
            list = list3;
            obj = objAwait;
            list2 = (List) obj;
            if (list2.isEmpty()) {
                arrayList = new ArrayList();
                if (!list.isEmpty()) {
                    arrayList.addAll(CollectionsKt.sortedWith(list, new a()));
                }
                arrayList.addAll(list2);
                g.this.F().o(arrayList);
            } else {
                arrayList = new ArrayList();
                if (!list.isEmpty()) {
                    arrayList.addAll(CollectionsKt.sortedWith(list, new a()));
                }
                arrayList.addAll(list2);
                g.this.F().o(arrayList);
            }
            Unit unit2 = Unit.INSTANCE;
            MethodRecorder.o(21537);
            return unit2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            MethodRecorder.i(21539);
            Object objInvokeSuspend = ((b) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(21539);
            return objInvokeSuspend;
        }
    }

    static {
        String str = com.android.thememanager.basemodule.resource.constants.b.f59335q;
        f86320p = str + "leica/";
        f86321q = str + "leica/temp/";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<o> D() {
        MethodRecorder.i(21553);
        j jVar = j.f86259a;
        if (jVar.a().a() == 0) {
            z8.a.t("tab_widget", "loadWidgetFromRoom is empty", new Object[0]);
            ArrayList arrayList = new ArrayList();
            MethodRecorder.o(21553);
            return arrayList;
        }
        List<o> listD = jVar.a().d();
        Intrinsics.checkNotNullExpressionValue(listD, "queryAllWidgets(...)");
        MethodRecorder.o(21553);
        return listD;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<o> E() throws Throwable {
        MethodRecorder.i(21554);
        if (!h.h()) {
            z8.a.i("tab_widget", "not leica pre-cust device", new Object[0]);
            ArrayList arrayList = new ArrayList();
            MethodRecorder.o(21554);
            return arrayList;
        }
        if (!s.f86263v.a().u0()) {
            z8.a.i("tab_widget", "minus not support pre-cust widget", new Object[0]);
            ArrayList arrayList2 = new ArrayList();
            MethodRecorder.o(21554);
            return arrayList2;
        }
        if (H()) {
            z8.a.i("tab_widget", "leica dir files is empty", new Object[0]);
            ArrayList arrayList3 = new ArrayList();
            MethodRecorder.o(21554);
            return arrayList3;
        }
        File[] fileArrListFiles = new File(f86319o).listFiles();
        if (fileArrListFiles == null) {
            ArrayList arrayList4 = new ArrayList();
            MethodRecorder.o(21554);
            return arrayList4;
        }
        File file = new File(f86321q);
        if (I(file, fileArrListFiles)) {
            for (File file2 : fileArrListFiles) {
                if (file2.isFile()) {
                    i.h(file2.getAbsolutePath(), f86321q + file2.getName());
                }
            }
        }
        if (J(file)) {
            File[] fileArrListFiles2 = file.listFiles();
            if (fileArrListFiles2 == null) {
                ArrayList arrayList5 = new ArrayList();
                MethodRecorder.o(21554);
                return arrayList5;
            }
            for (File file3 : fileArrListFiles2) {
                String absolutePath = file3.getAbsolutePath();
                String str = f86320p + i.t(file3.getName()) + File.separator;
                i.F(str);
                com.android.thememanager.basemodule.resource.e.K0(absolutePath, str, null);
            }
        }
        List<o> listK = K();
        MethodRecorder.o(21554);
        return listK;
    }

    private final int G(String str) {
        int i10;
        int i11;
        int style;
        MethodRecorder.i(21558);
        if (TextUtils.isEmpty(str)) {
            int style2 = v.GROUP.getStyle();
            MethodRecorder.o(21558);
            return style2;
        }
        Iterator it = StringsKt.split$default((CharSequence) str, new String[]{"_"}, false, 0, 6, (Object) null).iterator();
        while (true) {
            i10 = 0;
            if (!it.hasNext()) {
                i11 = 0;
                break;
            }
            List listSplit$default = StringsKt.split$default((CharSequence) it.next(), new String[]{"x"}, false, 0, 6, (Object) null);
            if (listSplit$default.size() == 2) {
                i10 = Integer.parseInt((String) listSplit$default.get(0));
                i11 = Integer.parseInt((String) listSplit$default.get(1));
                break;
            }
        }
        if (i10 == 0 && i11 == 0) {
            style = v.GROUP.getStyle();
        } else if (i10 == 2 && i11 == 2) {
            style = v.SPACE_2X2.getStyle();
        } else if (i10 == 4 && i11 == 2) {
            style = v.SPACE_4X2.getStyle();
        } else if (i10 == 4 && i11 == 1) {
            style = v.SPACE_4X1.getStyle();
        } else if (i10 == 4 && i11 == 4) {
            style = v.SPACE_4X4.getStyle();
        } else if (i10 == 1 && i11 == 2) {
            style = v.SPACE_1X2.getStyle();
        } else if (i10 == 2 && i11 == 1) {
            style = v.SPACE_2X1.getStyle();
        } else {
            style = (i10 == 2 && i11 == 3) ? v.SPACE_2X3.getStyle() : v.GROUP.getStyle();
        }
        MethodRecorder.o(21558);
        return style;
    }

    private final boolean H() {
        MethodRecorder.i(21557);
        File file = new File(f86319o);
        boolean z10 = true;
        if (!file.exists()) {
            MethodRecorder.o(21557);
            return true;
        }
        if (!file.isDirectory()) {
            MethodRecorder.o(21557);
            return true;
        }
        String[] list = file.list();
        if (list != null && list.length != 0) {
            z10 = false;
        }
        MethodRecorder.o(21557);
        return z10;
    }

    private final boolean I(File file, File[] fileArr) {
        MethodRecorder.i(21556);
        boolean z10 = true;
        if (file.exists()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                MethodRecorder.o(21556);
                return true;
            }
            if (fileArrListFiles.length == fileArr.length) {
                z10 = false;
            }
        }
        MethodRecorder.o(21556);
        return z10;
    }

    private final boolean J(File file) {
        MethodRecorder.i(21555);
        File[] fileArrListFiles = new File(f86320p).listFiles();
        if (fileArrListFiles == null) {
            MethodRecorder.o(21555);
            return false;
        }
        File[] fileArrListFiles2 = file.listFiles();
        if (fileArrListFiles2 == null) {
            MethodRecorder.o(21555);
            return false;
        }
        boolean z10 = fileArrListFiles2.length != fileArrListFiles.length - 1;
        MethodRecorder.o(21555);
        return z10;
    }

    private final List<o> K() {
        MethodRecorder.i(21559);
        ArrayList arrayList = new ArrayList();
        File file = new File(f86320p);
        if (!file.exists()) {
            MethodRecorder.o(21559);
            return arrayList;
        }
        if (!file.isDirectory()) {
            MethodRecorder.o(21559);
            return arrayList;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            MethodRecorder.o(21559);
            return arrayList;
        }
        try {
            for (File file2 : fileArrListFiles) {
                String absolutePath = file2.getAbsolutePath();
                String str = File.separator;
                if (!Intrinsics.areEqual(absolutePath + str, f86321q)) {
                    com.android.thememanager.basemodule.unzip.a aVar = new com.android.thememanager.basemodule.unzip.a(new File(file2.getAbsolutePath() + str + "description.xml"));
                    o oVar = new o("");
                    oVar.f86231k = 2;
                    oVar.f86222b = aVar.k();
                    String name = file2.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    int iG = G(name);
                    oVar.f86230j = iG;
                    oVar.f86232l = v.Companion.a(iG);
                    oVar.f86226f = f86319o + file2.getName() + ".mtz";
                    oVar.f86223c = (String) LocaleUtils.B(aVar.n(), LocaleUtils.d());
                    File file3 = new File(file2.getAbsolutePath() + str + "preview/");
                    if (file3.exists() && file3.isDirectory()) {
                        File[] fileArrListFiles2 = file3.listFiles();
                        if (fileArrListFiles2 == null) {
                            MethodRecorder.o(21559);
                            return arrayList;
                        }
                        for (File file4 : fileArrListFiles2) {
                            String strT = i.t(file4.getName());
                            Intrinsics.checkNotNull(strT);
                            if (StringsKt.endsWith(strT, "dark", true)) {
                                oVar.f86227g = file4.getAbsolutePath();
                            } else {
                                oVar.f86228h = file4.getAbsolutePath();
                            }
                        }
                    }
                    if (!TextUtils.isEmpty(oVar.f86222b)) {
                        arrayList.add(oVar);
                    }
                }
            }
        } catch (Exception e10) {
            Log.e("tab_widget", "load leica widget error", e10);
        }
        MethodRecorder.o(21559);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit M(g gVar) {
        MethodRecorder.i(21560);
        gVar.w();
        Unit unit = Unit.INSTANCE;
        MethodRecorder.o(21560);
        return unit;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit N(g gVar, com.android.thememanager.basemodule.ui.vm.e it) {
        MethodRecorder.i(21561);
        Intrinsics.checkNotNullParameter(it, "it");
        z8.a.t("tab_widget", "error: " + it.getMessage(), new Object[0]);
        gVar.v();
        Unit unit = Unit.INSTANCE;
        MethodRecorder.o(21561);
        return unit;
    }

    @l
    public final com.android.thememanager.basemodule.ui.vm.g<List<o>> F() {
        MethodRecorder.i(21551);
        com.android.thememanager.basemodule.ui.vm.g<List<o>> gVar = this.f86323l;
        MethodRecorder.o(21551);
        return gVar;
    }

    public final void L() {
        MethodRecorder.i(21552);
        com.android.thememanager.basemodule.ui.vm.j.c(this, new b(null), new Function0() { // from class: com.android.thememanager.widget.viewmodel.e
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return g.M(this.f86315a);
            }
        }, new Function1() { // from class: com.android.thememanager.widget.viewmodel.f
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return g.N(this.f86316a, (com.android.thememanager.basemodule.ui.vm.e) obj);
            }
        });
        MethodRecorder.o(21552);
    }
}
