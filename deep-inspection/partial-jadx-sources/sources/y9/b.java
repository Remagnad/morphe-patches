package y9;

import aa.e;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import javax.inject.Inject;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public e f25995e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final androidx.activity.b f25996h = new androidx.activity.b(23, this);

    @Inject
    public b() {
    }

    public final void a(boolean z2) {
        n nVar;
        EditText editTextA;
        e eVar = this.f25995e;
        if (eVar == null || (editTextA = eVar.a()) == null) {
            nVar = null;
        } else {
            LogTagBuildersKt.info(this, "hideKeyboard. " + editTextA + " " + editTextA.getWindowToken() + " clearFocus=" + z2);
            editTextA.removeCallbacks(this.f25996h);
            Object systemService = editTextA.getContext().getSystemService("input_method");
            k.k(systemService, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
            ((InputMethodManager) systemService).hideSoftInputFromWindow(editTextA.getWindowToken(), 2);
            if (z2) {
                editTextA.clearFocus();
            }
            nVar = n.f17980a;
        }
        if (nVar == null) {
            LogTagBuildersKt.info(this, "hideKeyboard fail " + this.f25995e);
        }
    }

    public final void b() {
        EditText editTextA;
        e eVar = this.f25995e;
        if (eVar != null && (editTextA = eVar.a()) != null) {
            editTextA.semRequestAccessibilityFocus();
            return;
        }
        LogTagBuildersKt.info(this, "requestSearchFocus fail " + this.f25995e);
    }

    public final void c(long j10) {
        EditText editTextA;
        e eVar = this.f25995e;
        if (eVar != null && (editTextA = eVar.a()) != null) {
            editTextA.postDelayed(this.f25996h, j10);
            return;
        }
        LogTagBuildersKt.info(this, "showKeyboard fail " + this.f25995e);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SipController";
    }
}
