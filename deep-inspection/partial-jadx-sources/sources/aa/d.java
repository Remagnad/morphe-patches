package aa;

import android.content.Context;
import android.text.InputFilter;
import android.text.Spanned;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.sec.android.app.launcher.R;
import d9.i0;

/* JADX INFO: loaded from: classes.dex */
public final class d extends InputFilter.LengthFilter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g f266a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(g gVar) {
        super(100);
        this.f266a = gVar;
    }

    @Override // android.text.InputFilter.LengthFilter, android.text.InputFilter
    public final CharSequence filter(CharSequence charSequence, int i6, int i10, Spanned spanned, int i11, int i12) {
        View root;
        Context context;
        gi.k.m(charSequence, SALoggingUtils.SA_SOURCE);
        gi.k.m(spanned, "dest");
        CharSequence charSequenceFilter = super.filter(charSequence, i6, i10, spanned, i11, i12);
        if (charSequenceFilter != null) {
            g gVar = this.f266a;
            i0 i0Var = gVar.f278n;
            boolean z2 = true;
            if (i0Var != null && (root = i0Var.getRoot()) != null && (context = root.getContext()) != null) {
                Toast.makeText(context, context.getResources().getString(R.string.character_exceedded, Integer.valueOf(gVar.f273i)), 0).show();
            }
            int length = charSequenceFilter.length();
            for (int i13 = 0; i13 < length; i13++) {
                int iCodePointAt = charSequenceFilter.toString().codePointAt(i13);
                if (iCodePointAt <= gVar.f275k && gVar.f274j <= iCodePointAt) {
                    LogTagBuildersKt.info(gVar, "Enclosed AlphaNumericCode is entered : " + charSequenceFilter.toString().codePointAt(i13));
                    return "";
                }
            }
            if (charSequence.length() > i6) {
                char cCharAt = charSequence.charAt(i6);
                gVar.getClass();
                if (cCharAt != 9770 && cCharAt != 10013) {
                    z2 = false;
                }
                if (z2) {
                    return "";
                }
            }
        }
        return charSequenceFilter;
    }
}
