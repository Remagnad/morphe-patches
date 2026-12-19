package m9;

import aa.j;
import aa.l;
import aa.o;
import aa.p;
import android.content.ContentResolver;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import androidx.databinding.adapters.TextViewBindingAdapter;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import d9.k0;
import dn.n;
import f9.u0;
import gi.k;
import i9.c;
import java.util.ArrayList;
import java.util.HashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import o9.i;

/* JADX INFO: loaded from: classes.dex */
public final class b implements TextViewBindingAdapter.OnTextChanged {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f17562a;

    public b(a aVar) {
        this.f17562a = aVar;
    }

    @Override // androidx.databinding.adapters.TextViewBindingAdapter.OnTextChanged
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        p oVar;
        InputViewModel inputViewModel = ((k0) this.f17562a).f8470l;
        if (inputViewModel != null) {
            inputViewModel.getClass();
            k.m(charSequence, "inputText");
            String string = charSequence.toString();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(inputViewModel), null, null, new l(inputViewModel, string.length() > 0, null), 3, null);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(inputViewModel), null, null, new j(inputViewModel, string.length() > 0, null), 3, null);
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(inputViewModel), null, null, new aa.k(inputViewModel, string.length() > 0, null), 3, null);
            String string2 = n.M0(n.K0(string).toString()).toString();
            if (k.d(string2, inputViewModel.f6358t)) {
                LogTagBuildersKt.info(inputViewModel, "onSearchTextChanged: skip same word " + string2.length());
                return;
            }
            inputViewModel.f6358t = string2;
            boolean z2 = string2.length() == 0;
            o9.k0 k0Var = inputViewModel.f6345e;
            if (z2) {
                c.f14208e.i(SALogging.Constants.Event.LAUNCH_SECOND_APP, "INPUT_INIT");
                oVar = new aa.n(k0Var);
            } else {
                oVar = k.d(string2, inputViewModel.f6355q) ? new o(k0Var, 1) : new o(k0Var, 0);
            }
            inputViewModel.f6354p = oVar;
            if (!k.d(string2, inputViewModel.f6355q)) {
                inputViewModel.f6355q = null;
            }
            inputViewModel.f6354p.b(string2);
            u0 u0Var = inputViewModel.f6349k;
            u0Var.getClass();
            u0Var.b();
            HashMap map = new HashMap();
            map.put(u0Var.f10733p, string2);
            String str = u0Var.B;
            if (str != null) {
            }
            String str2 = u0Var.C;
            if (str2 != null) {
            }
            String str3 = u0Var.D;
            if (str3 != null) {
            }
            map.put(u0Var.f10738u, u0Var.f10739v);
            u0Var.E.sendLog(u0Var.f10729l, map);
            if (inputViewModel.f6356r) {
                boolean z3 = inputViewModel.f6357s.f11639b;
                o9.k kVar = inputViewModel.f6348j;
                Log.d(kVar.f18679b, "initializeSettingProvider: index & init");
                Uri uri = kVar.f18680c;
                k.l(uri, "SETTINGS_URI");
                Bundle bundle = new Bundle();
                bundle.putBoolean("isDexMode", z3);
                ArrayList arrayListQ = uh.a.Q(new i("Settings", uri, "startIndexing", bundle));
                ContentResolver contentResolver = kVar.f18678a.getContentResolver();
                k.l(contentResolver, "context.contentResolver");
                kVar.a(contentResolver, arrayListQ);
                u0Var.c();
                inputViewModel.f6356r = false;
            }
        }
    }
}
