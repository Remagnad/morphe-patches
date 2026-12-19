package androidx.picker.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import androidx.picker.controller.strategy.AppItemStrategy;
import androidx.picker.controller.strategy.Strategy;
import androidx.picker.loader.select.SelectableItem;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.g2;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public abstract class u extends RecyclerView implements g2, t1.d, x1.a {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f2768t = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t1.h f2769e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f2770h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f2771i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y1.a f2772j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final m2.e f2773k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2774l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public a f2775m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public b f2776n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2777o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public r f2778p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public DisposableHandle f2779q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final s f2780r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final s f2781s;

    public u(Context context, AttributeSet attributeSet) throws Throwable {
        TypedArray typedArrayObtainStyledAttributes;
        RuntimeException e3;
        String str;
        String string;
        d2.b bVar;
        Strategy appItemStrategy;
        super(context, attributeSet, 0);
        this.f2771i = 15;
        this.f2774l = 0;
        TypedArray typedArray = null;
        String name = null;
        typedArray = null;
        this.f2775m = null;
        this.f2776n = null;
        this.f2780r = new s(this, 0);
        this.f2781s = new s(this, 1);
        this.f2770h = context;
        try {
            try {
                typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, s1.a.f21849e, 0, 0);
                try {
                    try {
                        string = typedArrayObtainStyledAttributes.getString(2);
                        try {
                            name = typedArrayObtainStyledAttributes.getString(0);
                            int i6 = typedArrayObtainStyledAttributes.getInt(1, 15);
                            this.f2771i = i6;
                            x1.b.a(this, "init strategy=" + string + ", roundedCorner=" + i6);
                            typedArrayObtainStyledAttributes.recycle();
                        } catch (RuntimeException e10) {
                            e3 = e10;
                            String str2 = name;
                            typedArray = typedArrayObtainStyledAttributes;
                            str = str2;
                            e3.printStackTrace();
                            if (typedArray != null) {
                                typedArray.recycle();
                            }
                            name = str;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        if (typedArrayObtainStyledAttributes != null) {
                            typedArrayObtainStyledAttributes.recycle();
                        }
                        throw th;
                    }
                } catch (RuntimeException e11) {
                    e3 = e11;
                    string = null;
                    typedArray = typedArrayObtainStyledAttributes;
                    str = null;
                }
            } catch (RuntimeException e12) {
                e3 = e12;
                str = null;
                string = null;
            }
            if (name == null) {
                try {
                    name = d2.b.class.getName();
                } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | NullPointerException | InvocationTargetException unused) {
                    bVar = new d2.b(context);
                }
            }
            bVar = (d2.b) Class.forName(name).getConstructor(Context.class).newInstance(context);
            x1.b.a(this, "used appPickerContext: " + bVar);
            setRecyclerListener(this);
            this.f2773k = (m2.e) bVar.f8275d.getValue();
            try {
                Objects.requireNonNull(string);
                appItemStrategy = (Strategy) Class.forName(string).getConstructor(d2.b.class).newInstance(bVar);
            } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | NullPointerException | InvocationTargetException unused2) {
                appItemStrategy = new AppItemStrategy(bVar);
            }
            y1.a aVar = new y1.a(appItemStrategy);
            this.f2772j = aVar;
            p pVar = new p(this, 1);
            this.f2773k.f17404a = new f0(this);
            ((List) aVar.f25912c).add(new q(this, pVar));
        } catch (Throwable th3) {
            th = th3;
            typedArrayObtainStyledAttributes = typedArray;
        }
    }

    public final n2.b e(n2.c cVar) {
        y1.a aVar = this.f2772j;
        aVar.getClass();
        gi.k.m(cVar, "appInfo");
        p2.h hVarB = aVar.b(cVar);
        if (!(hVarB instanceof p2.d)) {
            return null;
        }
        if (hVarB instanceof p2.c) {
            p2.c cVar2 = (p2.c) hVarB;
            if (cVar2.f19581a.getIcon() == null) {
                l2.b bVar = cVar2.f19582b;
                gi.k.m(bVar, "<this>");
                BuildersKt__BuildersKt.runBlocking$default(null, new k2.b(bVar, null), 1, null);
            }
        }
        return ((p2.d) hVarB).l();
    }

    public abstract t1.c f();

    public abstract androidx.recyclerview.widget.x1 g();

    public List<n2.b> getAppDataList() {
        return (List) this.f2772j.f25913d;
    }

    public int getAppListOrder() {
        return this.f2777o;
    }

    public String getLogTag() {
        return "SeslAppPickerView";
    }

    public int getType() {
        return this.f2774l;
    }

    public final void h() {
        t1.h hVar = new t1.h(f());
        this.f2769e = hVar;
        i(this.f2774l, hVar);
        setLayoutManager(g());
        setAdapter(this.f2769e);
        t1.h hVar2 = this.f2769e;
        hVar2.getClass();
        hVar2.f22714e.f22706n = this;
        seslSetGoToTopEnabled(true);
        seslSetFastScrollerEnabled(true);
        seslSetFillBottomEnabled(true);
    }

    public abstract void i(int i6, t1.h hVar);

    public final void j(String str, t tVar) {
        t1.h hVar;
        if (tVar != null && (hVar = this.f2769e) != null) {
            hVar.getClass();
            hVar.f22714e.f22707o = tVar;
        }
        t1.h hVar2 = this.f2769e;
        if (hVar2 != null) {
            hVar2.getFilter().filter(str);
        }
    }

    public final void k(List list) {
        x1.b.c(this, "submitList=" + Integer.valueOf(list.size()));
        this.f2772j.f(new ArrayList(list));
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        addOnScrollListener(this.f2781s);
        addOnScrollListener(this.f2780r);
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        setAdapter(null);
        super.onDetachedFromWindow();
        removeOnScrollListener(this.f2781s);
        removeOnScrollListener(this.f2780r);
    }

    public void setAppListOrder(int i6) {
        Comparator cVar;
        this.f2777o = i6;
        if (i6 == 1) {
            cVar = new z1.c(2);
        } else if (i6 == 2) {
            cVar = new z1.c(0);
        } else if (i6 != 3) {
            cVar = i6 != 4 ? null : new z1.b(new z1.c(0));
        } else {
            cVar = new z1.b(new z1.c(2));
        }
        y1.a aVar = this.f2772j;
        aVar.f25915f = cVar;
        aVar.g((List) aVar.f25913d, cVar);
    }

    public void setOnItemClickEventListener(a aVar) {
        this.f2775m = aVar;
        if (this.f2769e != null) {
            post(new p(this, 0));
        }
    }

    public void setOnStateChangeListener(b bVar) {
        this.f2776n = bVar;
    }

    public void setSearchFilter(String str) {
        j(str, null);
    }

    public void setStateAll(boolean z2) {
        Object next;
        b bVar;
        SelectableItem selectableItem;
        List list = (List) this.f2772j.f25911b;
        m2.e eVar = this.f2773k;
        eVar.getClass();
        gi.k.m(list, "viewDataList");
        Iterator it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((p2.h) next) instanceof p2.a));
        p2.a aVar = (p2.a) next;
        if (aVar != null) {
            ArrayList<p2.c> arrayList = new ArrayList();
            for (Object obj : list) {
                if (obj instanceof p2.c) {
                    arrayList.add(obj);
                }
            }
            for (p2.c cVar : arrayList) {
                if (!cVar.j() && (selectableItem = cVar.f19583c) != null) {
                    selectableItem.setValueSilence(Boolean.valueOf(z2));
                }
            }
            aVar.f19579a.setValue(Boolean.valueOf(z2));
            return;
        }
        ArrayList<n2.f> arrayList2 = new ArrayList();
        for (Object obj2 : list) {
            if (obj2 instanceof n2.f) {
                arrayList2.add(obj2);
            }
        }
        for (n2.f fVar : arrayList2) {
            if (!(fVar instanceof p2.c) || !((p2.c) fVar).j()) {
                SelectableItem selectableItemN = fVar.n();
                if (selectableItemN != null) {
                    selectableItemN.setValueSilence(Boolean.valueOf(z2));
                }
            }
        }
        f0 f0Var = eVar.f17404a;
        if (f0Var == null || (bVar = ((u) f0Var.f2600e).f2776n) == null) {
            return;
        }
        bVar.b(z2);
    }
}
