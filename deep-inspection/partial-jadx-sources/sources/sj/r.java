package sj;

import android.content.Context;
import android.text.InputFilter;
import android.text.Spanned;
import android.text.TextUtils;
import android.widget.Toast;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class r implements InputFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22605a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Toast f22606b;

    public r(Context context) {
        this.f22605a = context;
    }

    public final void a() {
        if (this.f22606b == null) {
            Context context = this.f22605a;
            this.f22606b = Toast.makeText(context, context.getResources().getString(R.string.character_exceedded, 100), 0);
        }
        Toast toast = this.f22606b;
        if (toast != null) {
            toast.show();
        }
    }

    @Override // android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i6, int i10, Spanned spanned, int i11, int i12) {
        int length = 100 - (spanned.length() - (i12 - i11));
        if (length == 0 && charSequence.length() > 0) {
            a();
        }
        if (length <= 0) {
            return "";
        }
        if (length >= i10 - i6) {
            return null;
        }
        if (charSequence.length() > 0) {
            a();
        }
        String string = charSequence.subSequence(i6, length + i6).toString();
        if (TextUtils.isEmpty(string)) {
            return "";
        }
        int length2 = string.length() - 1;
        if (Character.isHighSurrogate(string.charAt(length2))) {
            string = string.substring(0, length2);
        }
        if (TextUtils.isEmpty(string)) {
            return "";
        }
        if (Character.isLowSurrogate(string.charAt(0))) {
            string = string.substring(1);
        }
        return string;
    }
}
