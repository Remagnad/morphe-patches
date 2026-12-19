package com.samsung.app.honeyspace.edge.appsedge.app;

import android.os.Bundle;
import bi.o;
import bi.p;
import bi.u;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.AndroidEntryPoint;
import gi.b;
import gi.k;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import ti.w;
import uh.a;
import ui.h;
import ui.i;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class DeletePairAppActivity extends u implements LogTag {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f7707o = 0;

    @Inject
    public w dbHelper;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f7710l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f7711m;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7708j = "AppsEdge.DeletePairAppActivity";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b f7709k = new b();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7712n = -1;

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object d(DeletePairAppActivity deletePairAppActivity, Continuation continuation) {
        o oVar;
        deletePairAppActivity.getClass();
        if (continuation instanceof o) {
            oVar = (o) continuation;
            int i6 = oVar.f3843j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                oVar.f3843j = i6 - Integer.MIN_VALUE;
            } else {
                oVar = new o(deletePairAppActivity, continuation);
            }
        } else {
            oVar = new o(deletePairAppActivity, continuation);
        }
        Object objD = oVar.f3841h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = oVar.f3843j;
        if (i10 == 0) {
            a.l0(objD);
            w wVar = deletePairAppActivity.dbHelper;
            if (wVar == null) {
                k.Z("dbHelper");
                throw null;
            }
            oVar.f3840e = deletePairAppActivity;
            oVar.f3843j = 1;
            objD = ((h) wVar.f23222e).d(oVar);
            if (objD == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            deletePairAppActivity = oVar.f3840e;
            a.l0(objD);
        }
        for (i iVar : (List) objD) {
            String str = iVar.f24132j;
            String str2 = deletePairAppActivity.f7711m;
            if (str2 == null) {
                k.Z("itemInfo");
                throw null;
            }
            if (k.d(str, str2)) {
                deletePairAppActivity.f7712n = iVar.f24123a;
                break;
            }
        }
        return Boxing.boxBoolean(deletePairAppActivity.f7712n != -1);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7708j;
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        LogTagBuildersKt.info(this, "DeletePairAppActivity onCreate");
        this.f7710l = String.valueOf(getIntent().getStringExtra("message"));
        this.f7711m = String.valueOf(getIntent().getStringExtra("itemInfo"));
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new p(this, null), 3, null);
    }
}
