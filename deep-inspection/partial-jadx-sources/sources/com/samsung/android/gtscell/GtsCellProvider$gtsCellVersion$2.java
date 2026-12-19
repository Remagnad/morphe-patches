package com.samsung.android.gtscell;

import android.content.Context;
import android.content.res.Resources;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsCellProvider$gtsCellVersion$2 extends k implements a {
    final /* synthetic */ GtsCellProvider this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GtsCellProvider$gtsCellVersion$2(GtsCellProvider gtsCellProvider) {
        super(0);
        this.this$0 = gtsCellProvider;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        return Integer.valueOf(invoke());
    }

    public final int invoke() {
        Resources resources;
        Context context = this.this$0.getContext();
        if (context == null || (resources = context.getResources()) == null) {
            return -1;
        }
        return resources.getInteger(R.integer.gts_cell_version);
    }
}
