package t9;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.view.View;
import android.widget.TextView;
import androidx.lifecycle.ViewKt;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.u1;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.sec.android.app.launcher.R;
import f.o0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class l extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d9.m f22931h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f22932i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final u9.d f22933j;

    /* JADX WARN: Illegal instructions before constructor call */
    public l(d9.m mVar) {
        View root = mVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f22931h = mVar;
        Context context = mVar.getRoot().getContext();
        gi.k.l(context, "binding.root.context");
        this.f22932i = context;
        u9.d dVar = new u9.d(context);
        this.f22933j = dVar;
        mVar.f8517j.setAdapter(dVar);
    }

    @Override // t9.d
    public final void r(a aVar, CoroutineScope coroutineScope) {
        mm.n nVar;
        gi.k.m(aVar, "card");
        int iA = aVar.a();
        Context context = this.f22932i;
        Resources resources = context.getResources();
        gi.k.l(resources, "context.resources");
        y0.d dVar = new y0.d(resources, iA, aVar.e());
        s9.b bVar = new s9.b();
        bVar.f(q());
        Resources resources2 = context.getResources();
        gi.k.l(resources2, "context.resources");
        bVar.g(aVar.e(), resources2);
        d9.m mVar = this.f22931h;
        mVar.getClass();
        d9.i iVar = mVar.f8515h;
        iVar.c(aVar);
        d9.k kVar = mVar.f8516i;
        kVar.c(aVar);
        int i6 = 0;
        GridLayoutManager gridLayoutManager = new GridLayoutManager(aVar.e(), aVar.a() == 2 ? 0 : 1, false);
        int i10 = aVar.f22882f;
        List list = aVar.f22880d;
        ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((u9.c) it.next()).f23707a));
        }
        gridLayoutManager.R = new j(arrayList, i10);
        AnimatableRecyclerView animatableRecyclerView = mVar.f8517j;
        animatableRecyclerView.setLayoutManager(gridLayoutManager);
        animatableRecyclerView.getRecycledViewPool().a();
        Rect rectB = dVar.b();
        if (rectB != null) {
            animatableRecyclerView.setPadding(rectB.left, rectB.top, rectB.right, rectB.bottom);
            nVar = mm.n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            animatableRecyclerView.setPadding(0, 0, 0, 0);
        }
        u1 u1VarA = dVar.a();
        while (animatableRecyclerView.getItemDecorationCount() > 0) {
            animatableRecyclerView.removeItemDecorationAt(0);
        }
        if (u1VarA != null) {
            animatableRecyclerView.addItemDecoration(u1VarA);
        }
        View view = this.itemView;
        gi.k.l(view, "itemView");
        if (y0.d(view)) {
            View view2 = this.itemView;
            gi.k.l(view2, "itemView");
            mVar.setLifecycleOwner(ViewKt.findViewTreeLifecycleOwner(view2));
            iVar.f8462e.setOnClickListener(new o0(aVar, this, coroutineScope, bVar, 2));
        } else {
            view.addOnAttachStateChangeListener(new k(view, mVar, this, aVar, coroutineScope, bVar));
        }
        um.c cVarC = aVar.c();
        if (cVarC != null) {
            kVar.f8481e.setOnClickListener(new h(0, cVarC));
        }
        List listF = aVar.f();
        gi.k.k(listF, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.search.ui.honeypot.presentation.content.carditem.CardItem>");
        this.f22933j.a(listF, coroutineScope, bVar, false);
        kVar.f8484j.setOnLongClickListener(new i(i6, aVar, this));
        TextView textView = kVar.f8481e;
        Context context2 = this.itemView.getContext();
        gi.k.l(context2, "itemView.context");
        textView.semSetButtonShapeEnabled(k9.c.d0(context2));
        TextView textView2 = iVar.f8463h;
        Context context3 = this.itemView.getContext();
        gi.k.l(context3, "itemView.context");
        textView2.semSetButtonShapeEnabled(k9.c.d0(context3));
        iVar.f8463h.setContentDescription(s(aVar));
        kVar.f8482h.setImageBitmap(aVar.d());
        kVar.executePendingBindings();
        iVar.executePendingBindings();
    }

    public final String s(a aVar) {
        String string;
        if (gi.k.d(aVar.f22877a, "SUGGESTED_APPS") || gi.k.d(aVar.f22877a, "AppTask")) {
            string = this.f22932i.getString(R.string.apps_card_title);
            gi.k.l(string, "{\n            context.ge…pps_card_title)\n        }");
        } else {
            string = aVar.f22879c;
        }
        return com.honeyspace.ui.common.parser.a.k(string, " ", t(aVar));
    }

    public final String t(a aVar) {
        boolean z2 = aVar.B;
        Context context = this.f22932i;
        if (z2) {
            String string = context.getString(R.string.search_card_footer_action_show_fewer);
            gi.k.l(string, "{\n            context.ge…ion_show_fewer)\n        }");
            return string;
        }
        String string2 = context.getString(R.string.search_card_footer_title_show_more);
        gi.k.l(string2, "{\n            context.ge…itle_show_more)\n        }");
        return string2;
    }
}
