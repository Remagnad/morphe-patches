package com.honeyspace.ui.common;

import com.honeyspace.ui.common.parser.DataParser;
import gi.k;
import java.util.function.BiConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class f implements BiConsumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6519a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ um.e f6520b;

    public /* synthetic */ f(um.e eVar, int i6) {
        this.f6519a = i6;
        this.f6520b = eVar;
    }

    @Override // java.util.function.BiConsumer
    public final void accept(Object obj, Object obj2) {
        int i6 = this.f6519a;
        um.e eVar = this.f6520b;
        switch (i6) {
            case 0:
                InstallSessionHelper.updateSessionCache$lambda$0(eVar, obj, obj2);
                break;
            case 1:
                DataParser.updateInstallPackage$lambda$5(eVar, obj, obj2);
                break;
            default:
                k.m(eVar, "$tmp0");
                eVar.invoke(obj, obj2);
                break;
        }
    }
}
