package gf;

import android.view.View;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCell;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class i implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f12154e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ListExpandCell f12155h;

    public /* synthetic */ i(ListExpandCell listExpandCell, int i6) {
        this.f12154e = i6;
        this.f12155h = listExpandCell;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f12154e;
        ListExpandCell listExpandCell = this.f12155h;
        switch (i6) {
            case 0:
                int i10 = ListExpandCell.f7387k;
                gi.k.m(listExpandCell, "this$0");
                um.a aVar = listExpandCell.f7389h;
                if (aVar != null) {
                    if (!gi.k.d(((View) aVar.mo181invoke()).getParent(), listExpandCell)) {
                        ViewExtensionKt.removeFromParent((View) aVar.mo181invoke());
                        listExpandCell.addView((View) aVar.mo181invoke());
                        ef.a aVar2 = (ef.a) DataBindingUtil.getBinding((View) aVar.mo181invoke());
                        if (aVar2 != null) {
                            aVar2.f9714e.setOnClickListener(new i(listExpandCell, 1));
                        }
                    } else {
                        ViewExtensionKt.removeFromParent((View) aVar.mo181invoke());
                    }
                }
                break;
            default:
                int i11 = ListExpandCell.f7387k;
                gi.k.m(listExpandCell, "this$0");
                listExpandCell.b();
                break;
        }
    }
}
