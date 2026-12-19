package androidx.picker.features.composable.widget;

import android.view.View;
import android.widget.ImageView;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import p2.e;
import p2.h;

/* JADX INFO: loaded from: classes.dex */
public final class ComposableExpanderViewHolder extends ActionableComposableViewHolder {
    private e refferalItem;
    private final ImageView toggle;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ComposableExpanderViewHolder(View view) {
        super(view);
        k.m(view, "frameView");
        View viewFindViewById = view.findViewById(R.id.image_button);
        k.j(viewFindViewById);
        this.toggle = (ImageView) viewFindViewById;
        k.j(view.findViewById(R.id.switch_divider_widget));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: bindAdapter$lambda-2$lambda-1, reason: not valid java name */
    public static final void m26bindAdapter$lambda2$lambda1(ComposableExpanderViewHolder composableExpanderViewHolder, t1.c cVar, View view) {
        k.m(composableExpanderViewHolder, "this$0");
        k.m(cVar, "$adapter");
        e eVar = composableExpanderViewHolder.refferalItem;
        if (eVar == null) {
            k.Z("refferalItem");
            throw null;
        }
        view.setSelected(eVar.f19590c.isEmpty());
        composableExpanderViewHolder.checkCollapsed(cVar, view.isSelected());
    }

    private final void checkCollapsed(t1.c cVar, boolean z2) {
        int i6;
        ArrayList arrayList = cVar.f22700h;
        k.k(arrayList, "null cannot be cast to non-null type java.util.ArrayList<@[EnhancedNullability] androidx.picker.model.viewdata.ViewData>");
        e eVar = this.refferalItem;
        if (eVar == null) {
            k.Z("refferalItem");
            throw null;
        }
        int iIndexOf = arrayList.indexOf(eVar);
        if (z2) {
            int i10 = 0;
            while (true) {
                i6 = iIndexOf + 1;
                if (arrayList.size() <= i6) {
                    break;
                }
                Object obj = arrayList.get(i6);
                k.l(obj, "data[pos + 1]");
                if (!checkCollapsed$isCanBeCollapsed((h) obj)) {
                    break;
                }
                e eVar2 = this.refferalItem;
                if (eVar2 == null) {
                    k.Z("refferalItem");
                    throw null;
                }
                Object objRemove = arrayList.remove(i6);
                k.l(objRemove, "data.removeAt(pos + 1)");
                eVar2.f19590c.add(objRemove);
                i10++;
            }
            cVar.notifyItemRangeRemoved(i6, i10);
        } else {
            int i11 = iIndexOf + 1;
            e eVar3 = this.refferalItem;
            if (eVar3 == null) {
                k.Z("refferalItem");
                throw null;
            }
            Iterator it = eVar3.f19590c.iterator();
            int i12 = i11;
            while (it.hasNext()) {
                arrayList.add(i12, (h) it.next());
                i12++;
            }
            cVar.notifyItemRangeInserted(i11, (i12 - iIndexOf) - 1);
            e eVar4 = this.refferalItem;
            if (eVar4 == null) {
                k.Z("refferalItem");
                throw null;
            }
            eVar4.f19590c.clear();
        }
        cVar.notifyItemChanged(iIndexOf);
    }

    private static final boolean checkCollapsed$isCanBeCollapsed(h hVar) {
        return hVar instanceof p2.c;
    }

    @Override // androidx.picker.features.composable.ComposableViewHolder
    public void bindAdapter(t1.c cVar) {
        k.m(cVar, "adapter");
        this.toggle.setOnClickListener(new v1.d(5, this, cVar));
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void bindData(h hVar) {
        k.m(hVar, "viewData");
        if (hVar instanceof e) {
            e eVar = (e) hVar;
            this.refferalItem = eVar;
            this.toggle.setSelected(eVar.f19590c.isEmpty());
        }
    }

    @Override // androidx.picker.features.composable.ActionableComposableViewHolder, androidx.picker.features.composable.ComposableViewHolder
    public void onViewRecycled(View view) {
        k.m(view, "itemView");
        super.onViewRecycled(view);
        ImageView imageView = this.toggle;
        imageView.setSelected(false);
        imageView.setOnTouchListener(null);
        imageView.setOnClickListener(null);
    }
}
