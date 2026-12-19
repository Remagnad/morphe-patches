package androidx.picker.controller.strategy;

import a2.d;
import a2.e;
import b2.b;
import gi.k;
import java.util.Comparator;
import java.util.List;
import p2.h;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class AppItemStrategy extends Strategy {
    public static final e Companion = new e();
    private static final String TAG = "AppItemStrategy";
    private final b convertAppInfoDataTask;
    private final c parseAppDataTask;
    private final q2.b viewDataRepository;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppItemStrategy(d2.b bVar) {
        super(bVar);
        k.m(bVar, "appPickerContext");
        q2.b bVarA = bVar.a();
        this.viewDataRepository = bVarA;
        this.convertAppInfoDataTask = new b(new a2.b(3, bVarA));
        this.parseAppDataTask = w6.e.j(new a2.b(4, bVarA), new d(1, bVarA));
    }

    @Override // androidx.picker.controller.strategy.Strategy
    public List<h> convert(List<? extends n2.b> list, Comparator<h> comparator) {
        k.m(list, "dataList");
        return ((b2.e) this.parseAppDataTask.invoke(new a2.c(1, this, comparator))).b(list);
    }
}
