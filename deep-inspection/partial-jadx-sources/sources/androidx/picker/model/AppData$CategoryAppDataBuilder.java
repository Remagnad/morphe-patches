package androidx.picker.model;

import android.graphics.drawable.Drawable;
import gi.k;
import java.util.List;
import nm.o;
import o2.a;

/* JADX INFO: loaded from: classes.dex */
public final class AppData$CategoryAppDataBuilder {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f2321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Drawable f2322b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f2323c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public List f2324d;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public AppData$CategoryAppDataBuilder(a aVar) {
        this(aVar.f18536a.f18013h);
        k.m(aVar, "appData");
        this.f2322b = aVar.f18537b;
        this.f2323c = aVar.f18538c;
        List list = aVar.f18539d;
        k.m(list, "datas");
        this.f2324d = list;
    }

    public AppData$CategoryAppDataBuilder(String str) {
        k.m(str, "key");
        this.f2321a = str;
        this.f2324d = o.f18313e;
    }
}
