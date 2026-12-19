package com.samsung.android.rubin.sdk.module.generalpreference.lr.recommendation;

import android.net.Uri;
import android.os.Bundle;
import cn.n;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import com.samsung.android.rubin.sdk.module.generalpreference.lr.model.GeneralLRContent;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import mm.d;
import nm.m;
import nm.o;
import rg.g;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30GeneralLRRecommendation implements GeneralLRRecommendation {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final String model;
    private final List<Uri> uris;

    public V30GeneralLRRecommendation(String str) {
        k.m(str, OdmProviderContract.PATH_ODM_MODEL);
        this.model = str;
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30GeneralLRRecommendation$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30GeneralLRRecommendation$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(g.f21701a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.generalpreference.lr.recommendation.GeneralLRRecommendation
    public ApiResult<List<GeneralLRContent>, GeneralPreferenceResultCode> recommend() {
        List arrayList;
        ArrayList parcelableArrayList;
        Bundle bundle = new Bundle();
        bundle.putString("extra_model", this.model);
        Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(g.f21701a, "recommendation", (String) null, bundle);
        if (bundleCall != null) {
            bundleCall.setClassLoader(GeneralLRContent.class.getClassLoader());
        }
        int i6 = bundleCall != null ? bundleCall.getInt("extra_result") : 9;
        if (i6 != 1) {
            return new ApiResult.ERROR(GeneralPreferenceResultCode.Companion.fromContractCode(i6));
        }
        if (bundleCall == null || (parcelableArrayList = bundleCall.getParcelableArrayList("result_contents")) == null) {
            arrayList = o.f18313e;
        } else {
            List<com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRContent> listW0 = m.W0(parcelableArrayList);
            arrayList = new ArrayList(n.u0(listW0, 10));
            for (com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRContent generalLRContent : listW0) {
                GeneralLRContent.Companion companion = GeneralLRContent.Companion;
                k.l(generalLRContent, "it");
                arrayList.add(companion.fromOriginalModel(generalLRContent));
            }
        }
        return new ApiResult.SUCCESS(arrayList, GeneralPreferenceResultCode.Companion);
    }
}
