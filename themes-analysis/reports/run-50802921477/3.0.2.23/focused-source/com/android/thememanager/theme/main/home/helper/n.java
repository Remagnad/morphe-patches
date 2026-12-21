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
    public static final a f57727o = new a(null);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static n f57728p = null;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    @he.k
    public static final String f57729q = "TabRevision";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @he.k
    private final b0 f57730m = c0.c(new ra.a() { // from class: com.android.thememanager.theme.main.home.helper.m
        @Override // ra.a
        public final Object invoke() {
            return n.x();
        }
    });

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @he.k
    private final b f57731n;

    public static final class a {
        public /* synthetic */ a(u uVar) {
            this();
        }

        @k0
        @he.k
        public final n a() {
            n nVar;
            MethodRecorder.i(13354);
            n nVar2 = null;
            if (n.f57728p != null) {
                nVar = n.f57728p;
                if (nVar == null) {
                    kotlin.jvm.internal.f0.S("sInstance");
                    nVar = null;
                }
            } else {
                nVar = new n();
            }
            n.f57728p = nVar;
            n nVar3 = n.f57728p;
            if (nVar3 == null) {
                kotlin.jvm.internal.f0.S("sInstance");
            } else {
                nVar2 = nVar3;
            }
            MethodRecorder.o(13354);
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
            MethodRecorder.i(13303);
            Log.i("TabRevision", "ThemeResourceImportObserver onImportSuccessful");
            if (resource != null) {
                n nVar = n.this;
                if (kotlin.jvm.internal.f0.g("THEME", resource.getProductType())) {
                    nVar.r(LittleDotHintType.IMPORT);
                }
            }
            MethodRecorder.o(13303);
        }
    }

    public n() {
        b bVar = new b();
        this.f57731n = bVar;
        Log.i("TabRevision", "ThemeResourceImportObserver init");
        w().j(bVar);
    }

    private final com.android.thememanager.basemodule.unzip.b w() {
        MethodRecorder.i(13322);
        com.android.thememanager.basemodule.unzip.b bVar = (com.android.thememanager.basemodule.unzip.b) this.f57730m.getValue();
        MethodRecorder.o(13322);
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final com.android.thememanager.basemodule.unzip.b x() {
        MethodRecorder.i(13325);
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(com.android.thememanager.basemodule.controller.a.a());
        MethodRecorder.o(13325);
        return bVar;
    }

    @Override // androidx.lifecycle.f0
    protected void m() {
        MethodRecorder.i(13323);
        super.m();
        w().h();
        MethodRecorder.o(13323);
    }

    @Override // androidx.lifecycle.f0
    protected void n() {
        MethodRecorder.i(13324);
        super.n();
        w().k();
        MethodRecorder.o(13324);
    }
}
