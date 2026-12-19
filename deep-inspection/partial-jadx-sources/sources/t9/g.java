package t9;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.view.View;
import android.widget.TextView;
import androidx.lifecycle.ViewKt;
import androidx.recyclerview.widget.u1;
import com.google.android.flexbox.FlexboxLayoutManager;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.AnimatableRecyclerView;
import com.sec.android.app.launcher.R;
import f.o0;
import gi.k;
import java.util.List;
import kotlinx.coroutines.CoroutineScope;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class g extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d9.m f22914h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f22915i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final u9.d f22916j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f22917k;

    /* JADX WARN: Illegal instructions before constructor call */
    public g(d9.m mVar) {
        View root = mVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f22914h = mVar;
        Context context = mVar.getRoot().getContext();
        gi.k.l(context, "binding.root.context");
        this.f22915i = context;
        u9.d dVar = new u9.d(context);
        this.f22916j = dVar;
        this.f22917k = 3;
        mVar.f8517j.setAdapter(dVar);
    }

    @Override // t9.d
    public final void r(a aVar, CoroutineScope coroutineScope) {
        mm.n nVar;
        gi.k.m(aVar, "card");
        int iA = aVar.a();
        final Context context = this.f22915i;
        Resources resources = context.getResources();
        gi.k.l(resources, "context.resources");
        y0.d dVar = new y0.d(resources, iA, aVar.e());
        d9.m mVar = this.f22914h;
        mVar.getClass();
        d9.i iVar = mVar.f8515h;
        iVar.c(aVar);
        d9.k kVar = mVar.f8516i;
        kVar.c(aVar);
        final int i6 = this.f22917k;
        FlexboxLayoutManager flexboxLayoutManager = new FlexboxLayoutManager(context, i6) { // from class: com.honeyspace.search.ui.honeypot.presentation.content.card.FlexCardViewHolder$MaxLineFlexboxLayoutManager
            public final int V;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(context);
                k.m(context, "context");
                this.V = i6;
            }

            @Override // com.google.android.flexbox.FlexboxLayoutManager, r5.a
            public final int b() {
                return this.f4938z;
            }

            @Override // com.google.android.flexbox.FlexboxLayoutManager, r5.a
            public final List c() {
                List list = this.C;
                int size = list.size();
                int i10 = this.V;
                if (i10 > 0 && size > i10) {
                    list.subList(i10, size).clear();
                }
                return list;
            }
        };
        flexboxLayoutManager.h1(0);
        flexboxLayoutManager.i1();
        flexboxLayoutManager.j1();
        flexboxLayoutManager.g1(0);
        AnimatableRecyclerView animatableRecyclerView = mVar.f8517j;
        animatableRecyclerView.setLayoutManager(flexboxLayoutManager);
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
            kVar.f8481e.setOnClickListener(new o0(mVar, this, aVar, coroutineScope, 1));
        } else {
            view.addOnAttachStateChangeListener(new f(view, mVar, this, aVar, coroutineScope));
        }
        List listG = aVar.g();
        gi.k.k(listG, "null cannot be cast to non-null type kotlin.collections.List<com.honeyspace.search.ui.honeypot.presentation.content.carditem.CardItem>");
        this.f22916j.a(listG, coroutineScope, null, false);
        kVar.f8482h.setImageBitmap(aVar.d());
        kVar.f8481e.setTextColor(context.getColor(R.color.hot_word_refresh_color));
        TextView textView = kVar.f8481e;
        Context context2 = this.itemView.getContext();
        gi.k.l(context2, "itemView.context");
        textView.semSetButtonShapeEnabled(k9.c.d0(context2));
        kVar.executePendingBindings();
        iVar.executePendingBindings();
    }
}
