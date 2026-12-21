package com.android.thememanager.theme.main.home.helper;

import android.util.Log;
import androidx.annotation.k0;
import androidx.lifecycle.f0;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.miui.miapm.block.core.MethodRecorder;
import kotlin.b0;
import kotlin.c0;
import kotlin.jvm.internal.u;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends f0<LittleDotHintType> {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    @he.k
    public static final a f57726o = new a(null);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static n f57727p = null;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    @he.k
    public static final String f57728q = "TabRevision";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @he.k
    private final b0 f57729m = c0.c(new ra.a() { // from class: com.android.thememanager.theme.main.home.helper.m
        @Override // ra.a
        public final Object invoke() {
            return n.x();
        }
    });

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @he.k
    private final b f57730n;

    public static final class a {
        public /* synthetic */ a(u uVar) {
            this();
        }

        @k0
        @he.k
        public final n a() {
            n nVar;
            MethodRecorder.i(12937);
            n nVar2 = null;
            if (n.f57727p != null) {
                nVar = n.f57727p;
                if (nVar == null) {
                    kotlin.jvm.internal.f0.S("sInstance");
                    nVar = null;
                }
            } else {
                nVar = new n();
            }
            n.f57727p = nVar;
            n nVar3 = n.f57727p;
            if (nVar3 == null) {
                kotlin.jvm.internal.f0.S("sInstance");
            } else {
                nVar2 = nVar3;
            }
            MethodRecorder.o(12937);
            return nVar2;
        }

        private a() {
        }
    }

    public static final class b extends k {
        b() {
        }

        @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
        public void L(Resource resource) {
            MethodRecorder.i(13007);
            Log.i("TabRevision", "ThemeResourceImportObserver onImportSuccessful");
            if (resource != null) {
                n nVar = n.this;
                if (kotlin.jvm.internal.f0.g("THEME", resource.getProductType())) {
                    nVar.r(LittleDotHintType.IMPORT);
                }
            }
            MethodRecorder.o(13007);
        }
    }

    public n() {
        b bVar = new b();
        this.f57730n = bVar;
        Log.i("TabRevision", "ThemeResourceImportObserver init");
        w().j(bVar);
    }

    private final com.android.thememanager.basemodule.unzip.b w() {
        MethodRecorder.i(12978);
        com.android.thememanager.basemodule.unzip.b bVar = (com.android.thememanager.basemodule.unzip.b) this.f57729m.getValue();
        MethodRecorder.o(12978);
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final com.android.thememanager.basemodule.unzip.b x() {
        MethodRecorder.i(12981);
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(com.android.thememanager.basemodule.controller.a.a());
        MethodRecorder.o(12981);
        return bVar;
    }

    @Override // androidx.lifecycle.f0
    protected void m() {
        MethodRecorder.i(12979);
        super.m();
        w().h();
        MethodRecorder.o(12979);
    }

    @Override // androidx.lifecycle.f0
    protected void n() {
        MethodRecorder.i(12980);
        super.n();
        w().k();
        MethodRecorder.o(12980);
    }
}
