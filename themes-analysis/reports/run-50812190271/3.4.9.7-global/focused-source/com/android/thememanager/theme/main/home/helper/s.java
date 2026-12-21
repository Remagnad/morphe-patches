package com.android.thememanager.theme.main.home.helper;

import android.util.Log;
import androidx.annotation.l0;
import androidx.lifecycle.q0;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.miui.miapm.block.core.MethodRecorder;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes9.dex */
public final class s extends q0<i> {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    @mg.l
    public static final a f78198o = new a(null);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static s f78199p = null;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    @mg.l
    public static final String f78200q = "TabRevision";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @mg.l
    private final Lazy f78201m = LazyKt.lazy(new Function0() { // from class: com.android.thememanager.theme.main.home.helper.r
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return s.x();
        }
    });

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @mg.l
    private final b f78202n;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class a {
        public /* synthetic */ a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        @l0
        @mg.l
        public final s a() {
            s sVar;
            MethodRecorder.i(20265);
            s sVar2 = null;
            if (s.f78199p != null) {
                sVar = s.f78199p;
                if (sVar == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("sInstance");
                    sVar = null;
                }
            } else {
                sVar = new s();
            }
            s.f78199p = sVar;
            s sVar3 = s.f78199p;
            if (sVar3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("sInstance");
            } else {
                sVar2 = sVar3;
            }
            MethodRecorder.o(20265);
            return sVar2;
        }

        private a() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class b extends o {
        b() {
        }

        @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
        public void q(Resource resource) {
            MethodRecorder.i(20330);
            Log.i("TabRevision", "ThemeResourceImportObserver onImportSuccessful");
            if (resource != null) {
                s sVar = s.this;
                if (Intrinsics.areEqual("THEME", resource.getProductType())) {
                    sVar.r(i.IMPORT);
                }
            }
            MethodRecorder.o(20330);
        }
    }

    public s() {
        b bVar = new b();
        this.f78202n = bVar;
        Log.i("TabRevision", "ThemeResourceImportObserver init");
        w().j(bVar);
    }

    private final com.android.thememanager.basemodule.unzip.b w() {
        MethodRecorder.i(20270);
        com.android.thememanager.basemodule.unzip.b bVar = (com.android.thememanager.basemodule.unzip.b) this.f78201m.getValue();
        MethodRecorder.o(20270);
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final com.android.thememanager.basemodule.unzip.b x() {
        MethodRecorder.i(20273);
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(com.android.thememanager.basemodule.controller.a.a());
        MethodRecorder.o(20273);
        return bVar;
    }

    @Override // androidx.lifecycle.q0
    protected void m() {
        MethodRecorder.i(20271);
        super.m();
        w().h();
        MethodRecorder.o(20271);
    }

    @Override // androidx.lifecycle.q0
    protected void n() {
        MethodRecorder.i(20272);
        super.n();
        w().k();
        MethodRecorder.o(20272);
    }
}
