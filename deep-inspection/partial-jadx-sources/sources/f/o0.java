package f;

import android.content.Context;
import android.content.ContextWrapper;
import android.view.View;
import android.view.ViewParent;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.x1;
import com.google.android.flexbox.FlexboxLayoutManager;
import com.honeyspace.common.log.SALogging;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class o0 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10083e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f10084h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f10085i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Object f10086j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Object f10087k;

    public /* synthetic */ o0(Object obj, t9.d dVar, Object obj2, Object obj3, int i6) {
        this.f10083e = i6;
        this.f10084h = obj;
        this.f10085i = dVar;
        this.f10086j = obj2;
        this.f10087k = obj3;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        Method method;
        int i6 = this.f10083e;
        Object obj = this.f10085i;
        Object obj2 = this.f10084h;
        switch (i6) {
            case 0:
                if (((Method) this.f10086j) == null) {
                    View view2 = (View) obj2;
                    Context context = view2.getContext();
                    while (true) {
                        if (context == null) {
                            int id2 = view2.getId();
                            throw new IllegalStateException("Could not find method " + ((String) obj) + "(View) in a parent or ancestor Context for android:onClick attribute defined on view " + view2.getClass() + (id2 == -1 ? "" : " with id '" + view2.getContext().getResources().getResourceEntryName(id2) + "'"));
                        }
                        try {
                            if (!context.isRestricted() && (method = context.getClass().getMethod((String) obj, View.class)) != null) {
                                this.f10086j = method;
                                this.f10087k = context;
                            }
                            break;
                        } catch (NoSuchMethodException unused) {
                        }
                        context = context instanceof ContextWrapper ? ((ContextWrapper) context).getBaseContext() : null;
                    }
                }
                try {
                    ((Method) this.f10086j).invoke((Context) this.f10087k, view);
                    return;
                } catch (IllegalAccessException e3) {
                    throw new IllegalStateException("Could not execute non-public method for android:onClick", e3);
                } catch (InvocationTargetException e10) {
                    throw new IllegalStateException("Could not execute method for android:onClick", e10);
                }
            case 1:
                x1 layoutManager = ((d9.m) obj2).f8517j.getLayoutManager();
                gi.k.k(layoutManager, "null cannot be cast to non-null type com.google.android.flexbox.FlexboxLayoutManager");
                FlexboxLayoutManager flexboxLayoutManager = (FlexboxLayoutManager) layoutManager;
                ArrayList arrayList = new ArrayList(flexboxLayoutManager.C.size());
                int size = flexboxLayoutManager.C.size();
                for (int i10 = 0; i10 < size; i10++) {
                    r5.c cVar = (r5.c) flexboxLayoutManager.C.get(i10);
                    if (cVar.f21190d != 0) {
                        arrayList.add(cVar);
                    }
                }
                t9.g gVar = (t9.g) obj;
                int iMin = Math.min(gVar.f22917k, arrayList.size() - 1) + 1;
                int i11 = 0;
                for (int i12 = 0; i12 < iMin; i12++) {
                    i11 += ((r5.c) arrayList.get(i12)).f21190d;
                }
                t9.a aVar = (t9.a) this.f10086j;
                int i13 = aVar.A + i11;
                aVar.A = i13;
                s9.k kVar = aVar.f22894r;
                if (kVar != null && gi.k.d(kVar.f22206a.f4268a, "HOT_WORDS")) {
                    Context context2 = kVar.f22207b.f22180e;
                    gi.k.m(context2, "context");
                    context2.getSharedPreferences("pref_default", 0).edit().putInt("refresh_hot_words", i13).apply();
                }
                gVar.f22916j.a(((t9.a) this.f10086j).g(), (CoroutineScope) this.f10087k, null, false);
                return;
            default:
                t9.a aVar2 = (t9.a) obj2;
                String str = aVar2.f22877a;
                if (gi.k.d(str, "SUGGESTED_APPS") && !aVar2.B) {
                    i9.c.f14208e.d(SALogging.Constants.Screen.APPS_CLEAN_UP_PAGES);
                } else if (!gi.k.d(str, "SUGGESTED_APPS")) {
                    i9.c.f14208e.f(SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE, aVar2.B ? "COLLAPSE" : "EXPAND");
                }
                boolean z2 = !aVar2.B;
                aVar2.B = z2;
                s9.k kVar2 = aVar2.f22893q;
                if (kVar2 != null && gi.k.d(kVar2.f22206a.f4268a, "SUGGESTED_APPS")) {
                    Context context3 = kVar2.f22207b.f22180e;
                    gi.k.m(context3, "context");
                    context3.getSharedPreferences("pref_default", 0).edit().putBoolean("expand_suggestion_apps", z2).apply();
                }
                aVar2.f22900y = aVar2.B ? aVar2.f22901z : aVar2.f22899x;
                t9.l lVar = (t9.l) obj;
                lVar.f22933j.a(aVar2.f(), (CoroutineScope) this.f10086j, (s9.b) this.f10087k, true);
                d9.m mVar = lVar.f22931h;
                mVar.f8515h.f8463h.setContentDescription(lVar.s(aVar2));
                mVar.f8515h.f8463h.setText(lVar.t(aVar2));
                if (aVar2.B) {
                    return;
                }
                int absoluteAdapterPosition = lVar.getAbsoluteAdapterPosition();
                ViewParent parent = lVar.itemView.getParent();
                gi.k.k(parent, "null cannot be cast to non-null type androidx.recyclerview.widget.RecyclerView");
                x1 layoutManager2 = ((RecyclerView) parent).getLayoutManager();
                if (layoutManager2 != null) {
                    layoutManager2.w0(absoluteAdapterPosition);
                    return;
                }
                return;
        }
    }

    public o0(View view, String str) {
        this.f10083e = 0;
        this.f10084h = view;
        this.f10085i = str;
    }
}
