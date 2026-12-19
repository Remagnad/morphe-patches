package f;

import android.os.Bundle;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class q implements h3.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10094a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f10095b;

    public /* synthetic */ q(int i6, Object obj) {
        this.f10094a = i6;
        this.f10095b = obj;
    }

    @Override // h3.c
    public final Bundle saveState() {
        int i6 = this.f10094a;
        Object obj = this.f10095b;
        switch (i6) {
            case 0:
                Bundle bundle = new Bundle();
                ((androidx.appcompat.app.a) obj).getDelegate().getClass();
                return bundle;
            case 1:
                Map mapA = ((s.a) obj).a();
                Bundle bundle2 = new Bundle();
                for (Map.Entry entry : mapA.entrySet()) {
                    String str = (String) entry.getKey();
                    List list = (List) entry.getValue();
                    bundle2.putParcelableArrayList(str, list instanceof ArrayList ? (ArrayList) list : new ArrayList<>(list));
                }
                return bundle2;
            default:
                Bundle bundle3 = new Bundle();
                bundle3.putStringArrayList("classes_to_restore", new ArrayList<>((Set) obj));
                return bundle3;
        }
    }

    public q(h3.d dVar) {
        this.f10094a = 2;
        gi.k.m(dVar, "registry");
        this.f10095b = new LinkedHashSet();
        dVar.c("androidx.savedstate.Restarter", this);
    }
}
