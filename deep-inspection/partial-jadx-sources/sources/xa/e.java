package xa;

import android.content.Context;
import android.content.res.Resources;
import android.widget.TextView;
import androidx.appcompat.widget.v2;
import androidx.picker.widget.SeslAppPickerSelectLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.sec.android.app.launcher.R;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements v2, androidx.picker.widget.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f25260e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ va.a f25261h;

    public /* synthetic */ e(va.a aVar, l lVar) {
        this.f25261h = aVar;
        this.f25260e = lVar;
    }

    @Override // androidx.picker.widget.b
    public void a(n2.c cVar, boolean z2) {
        gi.k.m(cVar, "info");
        InputMethodManagerHelper inputMethodManagerHelper = InputMethodManagerHelper.INSTANCE;
        l lVar = this.f25260e;
        Context context = lVar.getContext();
        SeslAppPickerSelectLayout seslAppPickerSelectLayout = lVar.f25279m;
        if (seslAppPickerSelectLayout == null) {
            gi.k.Z("appPickerView");
            throw null;
        }
        inputMethodManagerHelper.hideKeyboard(context, seslAppPickerSelectLayout);
        LinkedHashMap linkedHashMap = lVar.f25281o;
        if (!linkedHashMap.containsKey(cVar) || gi.k.d(linkedHashMap.get(cVar), Boolean.valueOf(z2))) {
        } else {
            linkedHashMap.remove(cVar);
        }
        if (linkedHashMap.isEmpty() && !lVar.f25286t) {
            va.a aVar = this.f25261h;
            aVar.f24390m.u("", true);
            aVar.f24391n.setVisibility(0);
            aVar.f24392o.setVisibility(8);
            aVar.f24390m.setIconified(true);
        }
        if (linkedHashMap.size() <= 1) {
            lVar.f();
        }
        lVar.f25282p = z2 ? lVar.f25282p + 1 : lVar.f25282p - 1;
        va.a aVar2 = lVar.f25278l;
        if (aVar2 == null) {
            gi.k.Z("appsPickerContainerViewBinding");
            throw null;
        }
        TextView textView = aVar2.f24391n;
        gi.k.l(textView, "appsPickerContainerViewBinding.selectCountText");
        if (lVar.f25282p <= 0) {
            textView.setText(lVar.getContext().getResources().getString(R.string.select_apps));
            return;
        }
        Resources resources = lVar.getContext().getResources();
        int i6 = lVar.f25282p;
        textView.setText(resources.getQuantityString(R.plurals.selected_count, i6, Integer.valueOf(i6)));
    }

    @Override // androidx.picker.widget.b
    public void b(boolean z2) {
    }

    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextChange(String str) {
        gi.k.m(str, "newText");
        va.a aVar = this.f25261h;
        aVar.f24391n.setVisibility(8);
        l lVar = this.f25260e;
        LogTagBuildersKt.info(lVar, "Text submit");
        if (str.length() > 0) {
            SeslAppPickerSelectLayout seslAppPickerSelectLayout = lVar.f25279m;
            if (seslAppPickerSelectLayout == null) {
                gi.k.Z("appPickerView");
                throw null;
            }
            seslAppPickerSelectLayout.setMainViewTitle("");
        } else {
            SeslAppPickerSelectLayout seslAppPickerSelectLayout2 = lVar.f25279m;
            if (seslAppPickerSelectLayout2 == null) {
                gi.k.Z("appPickerView");
                throw null;
            }
            seslAppPickerSelectLayout2.setMainViewTitle(null);
        }
        lVar.d(str);
        aVar.f24392o.setVisibility(str.length() > 0 ? 8 : 0);
        return true;
    }

    @Override // androidx.appcompat.widget.v2
    public boolean onQueryTextSubmit(String str) {
        gi.k.m(str, "query");
        String strConcat = "Text changed ".concat(str);
        l lVar = this.f25260e;
        LogTagBuildersKt.info(lVar, strConcat);
        lVar.d(str);
        lVar.f25286t = false;
        this.f25261h.f24390m.clearFocus();
        return true;
    }
}
