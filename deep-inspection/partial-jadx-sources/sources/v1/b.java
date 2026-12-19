package v1;

import android.view.View;
import android.view.ViewStub;
import androidx.picker.features.composable.ComposableViewHolder;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.DisposableHandle;

/* JADX INFO: loaded from: classes.dex */
public final class b extends m implements l {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f24189k = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e2.g f24190i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f24191j;

    public b(View view, e2.g gVar) throws NoSuchMethodException {
        ComposableViewHolder composableViewHolder;
        super(view);
        this.f24190i = gVar;
        View viewFindViewById = view.findViewById(R.id.left_frame);
        gi.k.j(viewFindViewById);
        View viewFindViewById2 = view.findViewById(R.id.icon_frame);
        gi.k.j(viewFindViewById2);
        View viewFindViewById3 = view.findViewById(R.id.title_frame);
        gi.k.j(viewFindViewById3);
        View viewFindViewById4 = view.findViewById(R.id.widget_frame);
        gi.k.j(viewFindViewById4);
        List<mm.f> listP = uh.a.P(new mm.f(gVar.a(), (ViewStub) viewFindViewById), new mm.f(gVar.b(), (ViewStub) viewFindViewById4), new mm.f(gVar.d(), (ViewStub) viewFindViewById3), new mm.f(gVar.c(), (ViewStub) viewFindViewById2));
        ArrayList arrayList = new ArrayList();
        for (mm.f fVar : listP) {
            e2.e eVar = (e2.e) fVar.f17966e;
            ViewStub viewStub = (ViewStub) fVar.f17967h;
            if (eVar == null) {
                composableViewHolder = null;
            } else {
                Constructor declaredConstructor = eVar.b().getDeclaredConstructor(View.class);
                viewStub.setLayoutResource(eVar.a());
                composableViewHolder = (ComposableViewHolder) declaredConstructor.newInstance(viewStub.inflate());
            }
            if (composableViewHolder != null) {
                arrayList.add(composableViewHolder);
            }
        }
        this.f24191j = arrayList;
    }

    @Override // v1.l
    public final DisposableHandle i() {
        this.itemView.setPressed(true);
        this.itemView.postDelayed(new androidx.activity.b(4, this), 100L);
        return new DisposableHandle() { // from class: v1.a
            @Override // kotlinx.coroutines.DisposableHandle
            public final void dispose() {
                int i6 = b.f24189k;
            }
        };
    }

    @Override // v1.m
    public final void q(t1.c cVar) {
        gi.k.m(cVar, "adapter");
        Iterator it = this.f24191j.iterator();
        while (it.hasNext()) {
            ((ComposableViewHolder) it.next()).bindAdapter(cVar);
        }
    }

    @Override // v1.m
    public final void r(p2.h hVar) {
        gi.k.m(hVar, "data");
        super.r(hVar);
        for (ComposableViewHolder composableViewHolder : this.f24191j) {
            composableViewHolder.bindData(hVar);
            View view = this.itemView;
            gi.k.l(view, "itemView");
            composableViewHolder.onBind(view);
        }
    }

    @Override // v1.m
    public final void s() {
        super.s();
        for (ComposableViewHolder composableViewHolder : this.f24191j) {
            View view = this.itemView;
            gi.k.l(view, "itemView");
            composableViewHolder.onViewRecycled(view);
        }
    }
}
